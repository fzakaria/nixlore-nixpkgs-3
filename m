From: "bbarker" <bbarker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Haskell SDL2 package not building
Date: Thu, 06 Sep 2018 02:42:52 +0000
Message-ID: <46130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46130
X-GitHub-Login: bbarker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
Building library for sdl2-2.4.1.0.
// ... omitted log here
CallStack (from HasCallStack):
  error, called at src/Weigh.hs:360:12 in weigh-0.0.12-5HkD0a6iQ0cJY9KBylfKgT:Weigh
Test suite sdl-space: FAIL
Test suite logged to: dist/test/sdl2-2.4.1.0-sdl-space.log
0 of 1 test suites (0 of 1 test cases) passed.
builder for '/nix/store/mg7m1x9kfpdcadfkmci1wrqwrz9amf71-sdl2-2.4.1.0.drv' failed with exit code 1
error: build of '/nix/store/mg7m1x9kfpdcadfkmci1wrqwrz9amf71-sdl2-2.4.1.0.drv' failed
brandon@brandon-750-170se-DevContainer:~/workspace/hico/nix

$ echo $XDG_RUNTIME_DIR                                                                        
/run/user/1000
```
As can be seen `XDG_RUNTIME_DIR`  exists, and `/run/user/1000` is not empty on further inspection.

### Steps to reproduce

Install any package that depends on Haskell's interface to SDL2, e.g.:
```
nix-env -f "<nixpkgs>" -iA haskellPackages.Raincat 
```
## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.0-33-generic, Ubuntu, 18.04 LTS (Bionic Beaver)`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - channels(brandon): `"nixos-18.09pre147850.2428f5dda13, nixpkgs-18.09pre147700.03e47c388ac"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/brandon/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/46130
