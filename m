From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] neomutt: configure with zlib to enable imap compression
Date: Sat, 14 Mar 2020 11:03:17 +0000
Message-ID: <82570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82570
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Since version `20200313` neomutt can compress network traffic when using `imap` (see the [changelog](https://github.com/neomutt/neomutt/blob/b305258745770a1bd1fc7cc273d9b23d5cce015c/ChangeLog.md)). Build neomutt with zlib to enable support for this. It will be on by default and can then be toggled with `imap_deflate`.

###### Things done
Compiled with `zlib` as per this pr and verified that `neomutt` runs and 'echo $imap_deflate' yields `yes` (vs not set when using `neomutt` from current nixpkgs).
The closure size does not increase (`zlib` was already in the closure apparently).
  
- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/82570
base-commit: 17a0f62bed6ebf44c101f0de1bffeceae4bea40c
