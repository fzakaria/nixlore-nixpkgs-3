From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/top-level: attrs -> attrsOf for system.build
Date: Mon, 17 Feb 2020 19:29:10 +0000
Message-ID: <80162.c587130403@nixpkgs.nixlore.dev>
In-Reply-To: <80162@nixpkgs.nixlore.dev>
References: <80162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80162#issuecomment-587130403
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tracked down the infinite recursion with `attrsOf`. Just this `config.nix` reproduces it with `nix-instantiate nixos --arg configuration ./config.nix -A system`
```nix
{
  boot.loader.grub.device = "nodev";
  fileSystems."/".device = "test";

  services.nixosManual.showManual = true;
}
```

The recursion is coming from:
1. `system.build.toplevel` being evaluated as the entrypoint
2. This result of which depends on all `warnings`, which are therefore evaluated too
3. One of which is this one: https://github.com/NixOS/nixpkgs/blob/b92d2ce3a12ad0df2358aa2198f29e90faaaf0bc/nixos/modules/system/boot/systemd.nix#L808-L810 which is causing all `systemd.services.*.serviceConfig.Type`'s to be evaluated
4. The type of `serviceConfig` is the strict `attrsOf`: https://github.com/NixOS/nixpkgs/blob/69efb5cd343a947502bf2372c0385e0afc84c570/nixos/modules/system/boot/systemd-unit-options.nix#L245-L251, meaning evaluating `Type` also evaluates all other attributes next to it
5. One of which is this one: https://github.com/NixOS/nixpkgs/blob/02371d9410276e3049c2d9b4e03d9db6884f11ba/nixos/modules/services/misc/nixos-manual.nix#L60-L61
6. But this depends on `system.build.manual.manualHTMLIndex`, and because `system.build` uses the strict `attrsOf` too, this in turn causes all of `system.build.*` to be evaluated
7. One of which is our original `system.build.toplevel`, and there's the infinite recursion

So, there's multiple ways of solving this, each breaking this loop at a point:
- (break at 1.) Moving `toplevel` out of `system.build.*` into `system.toplevel`. This however would be problematic because third-party code depends on this being there (even though the option is marked internal)
- (break at 3.) Implementing assertions and warnings in the module system directly, such that that `serviceConfig` assertion can be done within the submodule. I've thought about this for some time, concluding that it's pretty hard to get right, if possible at all
- (break at 4.) Changing `serviceConfig` to use `lazyAttrsOf` instead. This seems to be a very good solution, as it's very reasonable to assume that systemd is the only place where it gets processed, and because of this one could set the `unitOption`'s `emptyValue` to something that gets later ignored by the systemd file builders (similar to what I'm doing in https://github.com/NixOS/nixpkgs/pull/75584)
- (break at 5.) Not making `ExecStart` depend on `system.build` by e.g. installing that index in `/run/current-system` and using that path instead there. While this would work, it doesn't sound like the right solution here
- (break at 6.) By making `system.build` be a `lazyAttrsOf` to break the recursion, which is the solution in this PR. I'm not a fan of this because I don't think there's a reasonable way to rescue `mkIf` definitions, which I'd think are probably indeed used for it (e.g. to check whether `system.build.isoImage` is available).

So I think the break at 4. is the most preferable here, so I suggest implementing that over the current break at 6.
