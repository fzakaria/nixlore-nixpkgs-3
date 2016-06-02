From: "pschuprikov" <pschuprikov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: boost headers: not recognized as "system"
Date: Thu, 02 Jun 2016 15:36:41 +0000
Message-ID: <15931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15931
X-GitHub-Login: pschuprikov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Compilation of a file that depends on _Boost_ using `clang++ -Weverything -Werror ...` results in an error:
```
include/boost/cstdint.hpp:33:11: error: macro name is a reserved identifier [-Werror,-Wreserved-id-macro]
```
The reason is the presence of `#line` preprocessor directive which essentially changes the effective file name, and it is no longer recognized  as a system header. The issue was introduced in 83cecbdcbcf1fa2d933a4bd2925e086bb7972008.
### Steps to reproduce

main.cpp:
``` c++
#include <boost/cstdint.hpp>

int main() {}
```
shell.nix:
``` nix
with import <nixpkgs>{}; {
  env-with-boost = stdenv.mkDerivation { 
    name = "env-with-boost"; buildInputs = [ boost ]; 
  };
}
```
Run:
``` bash
nix-shell
clang++ -Weverything -Werror main.cpp
```
## Technical details
- System: NixOS 16.03.769.f98d57b (Emu)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: 16.03.895.63b9785

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15931
