From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/1]_spidermonkey=5F52:_52.2.1gnome1_=E2=86=92_52.6.0?=
Date: Sun, 25 Feb 2018 23:49:11 +0000
Message-ID: <35592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35592
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Update to latest upstream version and remove some flags that caused errors:

`--enable-threadsafe` was removed in https://bugzilla.mozilla.org/show_bug.cgi?id=1253466, since SpiderMonkey is thread-safe by default now https://bugzilla.mozilla.org/show_bug.cgi?id=1031529.

`--enable-gcgenerational` also disappeared for some reason.

They had to be removed at some point between 52.2.1 and 52.4.0, which I also tested.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test
    - [x] `gjs`
- [x] Tested compilation of all pkgs that depend on this change
    - [x] `gnome3.gjs`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
    - [x] `js52`
    - [x] `js52-config`
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/35592
base-commit: 0c69b503560ac22ad78bbecac6b8d1fbcb126fe4
