From: "sheenobu" <sheenobu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: SDL2 pkg-config requires x11.
Date: Sun, 24 Jan 2016 03:51:13 +0000
Message-ID: <12585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12585
X-GitHub-Login: sheenobu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

SDL2 built with X11 must have the X11 pkg-config as a require. This is the simplest reproduction:

test.c:
```
#include <SDL_syswm.h>
int main() {}
```
gcc test.c $(pkg-config --cflags --libs sdl2):
```
In file included from test.c:1:0:
/nix/store/jq3c1i7aqs22l8pycvbmqczv8w9vmghr-SDL2-2.0.3/include/SDL2/SDL_syswm.h:70:22: fatal error: X11/Xlib.h: No such file or directory
#include <X11/Xlib.h>
                  ^
```
Versions:

nixos-version: 15.09.947.6783594 (Dingo)
reproduced against nixpkgs branch master / revision 7ccda42 via nix-shell.

Status: PR incoming

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12585
