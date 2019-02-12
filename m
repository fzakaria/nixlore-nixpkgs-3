From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Behavior of broken Sage package is confusing.
Date: Tue, 12 Feb 2019 17:26:55 +0000
Message-ID: <55648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55648
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

cc @timokau

I tried to install `sage` using the attribute in nixpkgs-unstable, it fetched a bunch of stuff, then ran tests for hours until it failed in the following way:
```
----------------------------------------------------------------------
sage -t --long /nix/store/1q8yyxdl943mx6xjrpfrsmpxayqb6162-sage-src-8.4/src/sage/modular/modform/element.py  # Timed out
sage -t --long /nix/store/1q8yyxdl943mx6xjrpfrsmpxayqb6162-sage-src-8.4/src/sage/symbolic/constants.py  # Timed out after testing finished
----------------------------------------------------------------------
Total time for all tests: 25598.8 seconds
    cpu time: 9816.4 seconds
    cumulative wall time: 12004.7 seconds
builder for '/nix/store/vv5ka0i2h5rjwycqlck9rkzwdk6xz6dh-sage-tests-8.4.drv' failed with exit code 4
cannot build derivation '/nix/store/2kh547n03xdshrny8g7fhdyvfcsh5gm2-sage-8.4.drv': 1 dependencies couldn't be built
error: build of '/nix/store/2kh547n03xdshrny8g7fhdyvfcsh5gm2-sage-8.4.drv' failed
```
After looking into the nixpkgs sources, I understood that this test package should have been built on Hydra but it was not available because it was broken. Said otherwise, I should have deduced that since the tests were running, I should kill the build and upgrade my nixpkgs version. This is quite confusing and it would be great if there was a way to make this more intuitive. But I have no idea how to fix this, except by quickly adding `broken=true` to the derivation when it fails on Hydra, without waiting for a fix.

### Steps to reproduce

`nix-env -f '<nixpkgs>' -iA sage` with nixpkgs pointing to 7c75afaf1ab983091c9064576eaf793594f01058.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/55648
