From: "roedals" <roedals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] stdenv/check-meta: Advertise the NIXPKGS_ALLOW_* environment variables
Date: Sat, 07 Mar 2020 16:49:14 +0000
Message-ID: <81990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81990
X-GitHub-Login: roedals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
This seemed like a reasonable addition whose absence has bothered me for a while.

###### What’s new
The error raised when trying to build a package marked as broken, insecure or unfree, or that is not supported on your system, will tell you about the environment variable you can set to ignore the error. Example:
```
error: Package ‘apple-framework-Foundation’ in /home/jakob/nixpkgs/pkgs/os-specific/darwin/apple-sdk/default.nix:137 is not supported on ‘x86_64-linux’, refusing to eva
luate.

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix, or you can set the NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM environment variable.

(use '--show-trace' to show detailed location information)
```
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] ~~Tested execution of all binary files (usually in `./result/bin/`)~~ N/A
- [ ] ~~Determined the impact on package closure size (by running `nix path-info -S` before and after)~~ N/A
- [x] Ensured that relevant documentation is up to date (I think)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/81990
base-commit: b33062005407bbcb7ea489a0a1171d40f6a6a442
