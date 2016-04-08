From: "bsmt" <bsmt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: LLVM 3.8 fails to build on OS X 10.11
Date: Fri, 08 Apr 2016 20:13:28 +0000
Message-ID: <14542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14542
X-GitHub-Login: bsmt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Seems like it's just a hash mismatch, but I'm not certain.

```
~ > nix-env -i llvm
installing ‘llvm-3.8.0’
these derivations will be built:
  /nix/store/08fy4bggcvgck44jsds0kzaa3md5n1x2-libcxxabi-3.8.0.src.tar.xz.drv
  /nix/store/fyz4jqrccjqfl3cm5n2if4bvdl6k3c9i-libcxx-3.8.0.src.tar.xz.drv
  /nix/store/k04fx9qdz339dy3hpf0k4vpsqw8m0gp0-libc++abi-3.8.0.drv
  /nix/store/jjnfrdz0cj91zdixssbshbbd3wnj9z81-llvm-3.8.0.drv
building path(s) ‘/nix/store/qzdqpri06k1im9kdl3gr80ii5dksmbsb-libcxx-3.8.0.src.tar.xz’
trying http://llvm.org/releases/3.8.0/libcxx-3.8.0.src.tar.xz
output path ‘/nix/store/qzdqpri06k1im9kdl3gr80ii5dksmbsb-libcxx-3.8.0.src.tar.xz’ has sha256 hash ‘0yr3fh8vj38289b9cwk37zsy7x98dcd3kjy7xxy8mg20p48lb01n’ when ‘0i7iyzk024krda5spfpfi8jksh83yp3bxqkal0xp76ffi11bszrm’ was expected
cannot build derivation ‘/nix/store/k04fx9qdz339dy3hpf0k4vpsqw8m0gp0-libc++abi-3.8.0.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/jjnfrdz0cj91zdixssbshbbd3wnj9z81-llvm-3.8.0.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/jjnfrdz0cj91zdixssbshbbd3wnj9z81-llvm-3.8.0.drv’ failed
```
### Steps to reproduce

`nix-env -i llvm-3.8.0`
## Technical details
- System: OS X 10.11
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: Given command doesn't work, likely due to my configuration, but nix-channel --update downloads from nixpkgs-16.09pre80183.551296a

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14542
