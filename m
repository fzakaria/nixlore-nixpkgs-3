From: "josefs" <josefs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Building octave-4.0.1 results in segfault in one of the tests
Date: Wed, 06 Apr 2016 07:46:00 +0000
Message-ID: <14490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14490
X-GitHub-Login: josefs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I've been running octave-4.0.0 but now nixpkgs offers a newer version. When I try to upgrade I run into problems. Nix builds octave seemingly successfully but then runs the tests and one of them results in a segfault. Here's the end of the output during the build:

```
  scripts/general/prepad.m .................................... PASS     17/17  
  scripts/general/profile.m ...................................panic: Segmentation fault -- stopping myself...
Makefile:2802: recipe for target 'check' failed
make[1]: *** [check] Segmentation fault (core dumped)
make[1]: Leaving directory '/tmp/nix-build-octave-4.0.1.drv-0/octave-4.0.1/test'
Makefile:3071: recipe for target 'check' failed
make: *** [check] Error 2
builder for ‘/nix/store/1lq2m6zpyav6x6ibkvw4vgvhy4f0z6jj-octave-4.0.1.drv’ failed with exit code 2
error: build of ‘/nix/store/1lq2m6zpyav6x6ibkvw4vgvhy4f0z6jj-octave-4.0.1.drv’ failed
```
### Steps to reproduce

Since I already have octave installed I just did:

```
nix-channel --update
nix-env --upgrade
```
## Technical details
- System: Ubuntu 15.10
- Nix version: 1.11.2
- Nixpkgs version: 16.09pre79463.d88ae10

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14490
