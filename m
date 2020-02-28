From: "aaronjanse" <aaronjanse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] papermc: init at 1.15.2r121
Date: Fri, 28 Feb 2020 00:44:30 +0000
Message-ID: <81223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81223
X-GitHub-Login: aaronjanse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
PaperMC is a significantly faster Minecraft server implementation than the one provided by Mojang. I'm currently using `papermc` as the `services.minecraft-server.package` for a NixOS machine.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

Note that I borrowed the `preferLocalBuild` attribute from the vanilla `minecraft-server` package. I'm [not sure what this does](https://discourse.nixos.org/t/meaning-of-preferlocalbuild/6047).

Also, do I need both `dontUnpack` and `phases`? I thought the latter is discouraged?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/81223
base-commit: 1c8118caac36497d31b7bc945a4ad0060b759777
