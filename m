From: "neilmayhew" <neilmayhew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskellPackages.download-curl: revision 1 -> revision 2
Date: Tue, 08 Nov 2016 00:51:18 +0000
Message-ID: <20247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20247
X-GitHub-Login: neilmayhew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

`download-curl` is broken by a new version of `tagsoup` that exceeds `download-curl`'s upper bound. This change backports a minimal change from the regular Hackage import on `master`, and fixes issue #20141.

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

This fixes a build failure caused by a new version of tagsoup that broke download-curl's dependency bounds

Fixes issue #20141. Backports a minimal change from the regular Hackage import on master.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/20247
base-commit: 8a5c3768529d787e6e272d4868eed57fa46d4826
