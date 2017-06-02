From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Assumed value of MB_LEN_MAX wrong with clang
Date: Fri, 02 Jun 2017 21:48:27 +0000
Message-ID: <26334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26334
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description/Steps to reproduce

Compiling following snippet with `clang -ffreestanding foo.c` (and any other way to get clang such as `cc` provided by `clangStdenv` package):
```
#include<limits.h>
#include<stdlib.h>

int main(void) { return 0; }
```
will fail with
```
In file included from /tmp/foo.c:2:
In file included from /nix/store/vrr9maj9lqj2xwndlx3kh07vhnc111i2-glibc-2.25-dev/include/stdlib.h:941:
/nix/store/vrr9maj9lqj2xwndlx3kh07vhnc111i2-glibc-2.25-dev/include/bits/stdlib.h:90:3: error: "Assumed value of MB_LEN_MAX wrong"
# error "Assumed value of MB_LEN_MAX wrong"
  ^
1 error generated.
```
This does not happen on Arch Linux, nor does it happen with GCC, nor does it happen without `-ffreestanding`, so I assume it is NixOS’ fault.

## Technical details

* System: 17.09pre108282.53835c93cb (Hummingbird)
* Nix version: nix-env (Nix) 1.11.9

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26334
