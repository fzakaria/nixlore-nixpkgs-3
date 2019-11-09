From: "cko" <cko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] sablotron: remove
Date: Sat, 09 Nov 2019 18:06:00 +0000
Message-ID: <73126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73126
X-GitHub-Login: cko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Motivation for this change 
* Sablotron hasn't been updated for 9 years ( see: https://sourceforge.net/projects/sablotron/files/ )
* It is no longer required for LibreOffice. I haven't found the exact place, but there are a couple of hints here an there eg. https://bugs.documentfoundation.org/show_bug.cgi?id=37001#c8 and https://github.com/LibreOffice/core/commit/c97f34c72b151cd6820cbae5ad94743ec0379de3 . Beside two comments it isn't referenced anywhere in the LibreOffice source code anymore.  

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @7c6f434c

---
GitHub: https://github.com/NixOS/nixpkgs/pull/73126
base-commit: e9e7210eba89606ac3216de4d7fc0d950e4b837a
