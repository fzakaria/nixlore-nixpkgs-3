From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Valgrind's memcheck reporting many false positives
Date: Fri, 19 May 2017 13:05:46 +0000
Message-ID: <25917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25917
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
This issue is caused by 33ff74ced6faad7fe15b3724c453d8646e10b6e5, which removes the valgrind suppressions in libdrm introduced by 6437b2108d7d0a576d290f9d3071c47665c86a90.

### Steps to reproduce
Save as sdltest.c:
```c
#include <SDL2/SDL.h>
#include <time.h>

int main() {
    SDL_Init(SDL_INIT_VIDEO);
}
```
Save as default.nix:
```nix
with import <nixpkgs> {};

stdenv.mkDerivation {
  src = lib.cleanSource ./.;
  name = "sdltest";
  buildInputs = [SDL2];
  phases = [ "unpackPhase" "buildPhase" ];
  buildPhase = ''
    mkdir -p $out/bin
    gcc -o $out/bin/sdltest sdltest.c -lSDL2
  '';
}
```
Build and run `valgrind result/bin/sdltest`. This should not produce any errors, but does.

## Technical details

- Sandboxing enabled: yes
- System: 17.03.1123.4a7a03913d (Gorilla)
- Nix version: nix-env (Nix) 1.11.8
- Nixpkgs version: "17.03.1123.4a7a03913d"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25917
