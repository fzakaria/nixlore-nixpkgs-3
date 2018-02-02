From: "jammerful" <jammerful@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] audiofile: Update Patch File Location
Date: Fri, 02 Feb 2018 18:14:57 +0000
Message-ID: <34535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34535
X-GitHub-Login: jammerful
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Debian changed git servers for pkg-multimedia, and the patches are no longer available:
```
$ curl -Lv https://anonscm.debian.org/cgit/pkg-multimedia/audiofile.git/plain/debian/patches/04_clamp-index-values-to-fix-index-overflow-in-IMA.cpp.patch?h=debian/0.3.6-4

< HTTP/1.1 404 Not found
< Date: Fri, 02 Feb 2018 18:13:41 GMT
< Server: Apache/2.2.22 (Debian)
< Expires: Thu, 01 Jan 1970 00:00:05 GMT
< Last-Modified: Fri, 02 Feb 2018 18:13:41 GMT
< X-Robots-Tag: noindex, nofollow
< Vary: Accept-Encoding
< Transfer-Encoding: chunked
< Content-Type: text/html; charset=UTF-8
```
This is causing my builds to fail, the issue has not been detected in nixpkgs/trunk due to caching.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/34535
base-commit: 33e744a5b4cbc8efdd3da870d3fab47c06d49227
