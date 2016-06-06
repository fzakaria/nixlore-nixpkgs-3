From: "kamilchm" <kamilchm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/78] Rework goPackages
Date: Mon, 06 Jun 2016 01:50:03 +0000
Message-ID: <16017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16017
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This is my try on better `goPackages` as I mentioned in https://github.com/NixOS/nixpkgs/pull/13819#issuecomment-195839153 

I started with an assumption that there's no need to have `goPackages` that aren't used in a compiled program. So I've created new derivations in proper program categories for all `all-packages.nix` that comes from `go-packages.nix` using prototype tool `go2nix`.
All program dependencies are extracted to json file than can include other json dependency files for better package reuse and making overrides possible.
`libs.json` and `deps.json` files can be easily updated with tools like proposed in https://github.com/NixOS/nixpkgs/pull/13819 or generated from go native dependency managers.

There are few more things to do, but I'm looking for feedback to proritize tasks. Let's make go packaging better.

CC: @edolstra @cstrahan @copumpkin @viric @hrdinka @wkennington @zimbatm 
###### Things done
- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/16017
base-commit: edc36a0091c61cc60d3607d5e73ad22e078f8307
