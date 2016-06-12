From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] [wip] wxWidgets: move wxGTK-* to one wxWidgets folder
Date: Sun, 12 Jun 2016 19:59:05 +0000
Message-ID: <16192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16192
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

wxGTK had a lot of code duplication. This merges wxGTK\* and wxmac into one "wxWidgets/default.nix" file.
###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [x] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
- removes wxmac
- removes wxGTK28, wxGTK29, wxGTK30
- adds "compat28" and "compat30" flags
- add aliases for wxmac, wxGTK28, wxGTK29, wxGTK30
- resolves #16066

---
GitHub: https://github.com/NixOS/nixpkgs/pull/16192
base-commit: 875c286ba39a93b36274bb8ccecdd33a5af83b00
