From: "womfoo" <womfoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] curl: 7.50.0 -> 7.50.1
Date: Wed, 03 Aug 2016 18:00:49 +0000
Message-ID: <17486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17486
X-GitHub-Login: womfoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
- the curl upgrade to 7.50.0 (#17152) broke several packages
- latest release includes a fix (curl/curl#926) to not break most apps
- too many packages for nox-review to build locally
- but I was able to build kodi, quvi, warmux

```
$ nix-build -A curl -A kodi -A quvi -A warmux
/nix/store/6airsa06qmgy746s9bv90fbkzgcyw9yr-curl-7.50.1-dev
/nix/store/n1cflbvnzx7bhywdvbqj5y5820xm4gh1-kodi-16.1
/nix/store/hkwxys3h8sf5sjvix57qsppd0zcw6cgd-quvi-0.9.5
/nix/store/99y4mais03m3y40lnr1zlzfhq6r91sch-warmux-11.04.1
```
###### Things done
- [x] Tested using sandboxing
  ([nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS,
    or option `build-use-chroot` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17486
base-commit: 2a4312d92b0ca48392e42f89a35de5c1ef9981fe
