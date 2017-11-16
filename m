From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Missing __sincos header on macOS
Date: Thu, 16 Nov 2017 01:31:33 +0000
Message-ID: <31725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31725
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting this error while building Firefox:
```
/private/tmp/nix-build-firefox-unwrapped-56.0.2.drv-0/firefox-56.0.2/js/src/jsmath.cpp:921:5: error: use of undeclared identifier '__sincos'
    __sincos(x, sin, cos);
    ^
```
From what I can tell, __sincos should be available in math.h but jsmath.cpp can't find it. For instance this fails:
```
nix-shell '<nixpkgs>' -p stdenv --run '(echo "#include <math.h>"; echo "int main() { __sincos(0, sin, cos); return 0; }") | clang -x c -'
```
Full log is available at:

https://gist.github.com/matthewbauer/d2068d9f6a41f43276f271e2dbbe80bc

Branch is at:

https://github.com/matthewbauer/nixpkgs/tree/firefox-on-macos

Some people who might know about Darwin stdenv:
/cc @copumpkin @LnL7

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31725
