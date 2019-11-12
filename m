From: "baracoder" <baracoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] dotnet-sdk: Allow multiple packages
Date: Tue, 12 Nov 2019 00:12:09 +0000
Message-ID: <73262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73262
X-GitHub-Login: baracoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Colleagues have switched some projects to version 3.0 of .NET Core. I want my development environment to work with all versions.
This changes allow to combine multiple SDKs and runtimes.

in `configuration.nix`
```
  dotnetCombined = with dotnetCorePackages; combinePackages {
    cli=sdk_3_1_preview;
    withSdks = [ sdk_2_2 sdk_3_0 sdk_3_1_preview ];
    withRuntimes = [ aspnetcore_2_1 sdk_3_0 sdk_2_2 sdk_3_1_preview  ];
  };
```
This setup worked so far. I am open for suggestions.

Using the runtime packages, it should also be possible to build smaller docker images for deployment.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @kuznero

###### Related issues

https://github.com/NixOS/nixpkgs/issues/73193
https://github.com/NixOS/nixpkgs/pull/72300
https://github.com/NixOS/nixpkgs/pull/69392
https://github.com/NixOS/nixpkgs/pull/69382
https://github.com/NixOS/nixpkgs/pull/69391

---
GitHub: https://github.com/NixOS/nixpkgs/pull/73262
base-commit: 7ed93fc8b939e4824214e60d192ce62c47f3d7fc
