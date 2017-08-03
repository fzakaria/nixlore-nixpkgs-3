From: "lukeadams" <lukeadams@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GCC5 Build Failure [Darwin]
Date: Thu, 03 Aug 2017 02:44:28 +0000
Message-ID: <27889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27889
X-GitHub-Login: lukeadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
gcc5 and the dependant gfortran5 packages are failing as of 31 July
Failures: [ [gcc5](https://hydra.nixos.org/job/nixpkgs/trunk/gcc5.x86_64-darwin) [gfortran5](https://hydra.nixos.org/build/57627526#tabs-summary) ] [[hydra newly failing](https://hydra.nixos.org/eval/1380082?filter=gcc&compare=1379999&full=#tabs-now-fail)]

### Steps to reproduce
Building either package using `nix-build '<nixpkgs>' -A gcc5` or `nix-build '<nixpkgs>' -A gfortran5` fails.
## Technical details
```
../../gcc-5.4.0/libiberty/fibheap.c:151:7: warning: this function declaration is not a prototype [-Wstrict-prototypes]
../../gcc-5.4.0/libiberty/fibheap.c:220:30: error: use of undeclared identifier 'LONG_MIN'
  if (okey == key && okey != FIBHEAPKEY_MIN)
                             ^
../../gcc-5.4.0/libiberty/fibheap.c:38:24: note: expanded from macro 'FIBHEAPKEY_MIN'
#define FIBHEAPKEY_MIN  LONG_MIN
                        ^
../../gcc-5.4.0/libiberty/fibheap.c:261:36: error: use of undeclared identifier 'LONG_MIN'
  fibheap_replace_key (heap, node, FIBHEAPKEY_MIN);
                                   ^
```
* System: (MacOS 10.11.6 and MacOS 10.12.6, both nix-multiuser install)
* Nix version: (1.11.13)
* Nixpkgs version: (17.09pre-git)
* Sandboxing enabled: (relaxed)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27889
