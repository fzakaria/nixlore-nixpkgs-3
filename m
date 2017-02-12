From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] pam_oath: require OATH and pam_unix credentials to be valid
Date: Sun, 12 Feb 2017 23:24:41 +0000
Message-ID: <22724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22724
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Can people interested in this functionality check this out?

`requisite` checks the OATH token first then password and fails immediately if the token isn't valid, plus fails if the unix password fails.

re https://github.com/NixOS/nixpkgs/pull/22393 https://github.com/NixOS/nixpkgs/issues/14997 
cc @spacefrogg @clefru @spacekitteh @spinus @wizeman @vcunat @obadz @cleverca22 @fpletz 

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/22724
base-commit: 939c846ae7c2b330dbc317e4703926dbd554b030
