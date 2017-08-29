From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gnupg: 2.1.23 -> 2.2.0
Date: Tue, 29 Aug 2017 07:15:12 +0000
Message-ID: <28671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28671
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


###### Motivation for this change

This is the first release of the gpg-2.2 branch (gpg-2.1.23 was  acting as a release candidate).

According to the announcement, gpg-2.1.* will not be maintained after 2017-12-31, so within the `17.09` lifetime. Therefore it seems that the 2.2 branch should make it as default in the next release.

Also, at the moment I did not remove the 2.1.* derivation since many older gpg versions are still in nixpkgs, but I do not see reasons to keep it and it should be dropped by its end of life.

See http://lists.gnu.org/archive/html/info-gnu/2017-08/msg00012.html
for release information

###### Things done

- [X] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/28671
base-commit: 8988f8589a58de5596f5ef4ff39f72a29fc34ebb
