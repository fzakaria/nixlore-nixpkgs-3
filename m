From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Clang++ wrapper does not add standard header
Date: Sun, 27 Aug 2017 08:55:18 +0000
Message-ID: <28604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28604
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

clang++ should receive its standard C++ include path from its wrapper.
However this is not the case.

### Steps to reproduce
```bash
cat foo.cpp <<EOF
#include <iostream>
int main() { }
EOF
nix-shell -p clang --command 'clang++ foo.cpp'
foo.cpp:1:10: fatal error: 'iostream' file not found
#include <iostream>
         ^~~~~~~~~~
1 error generated.
```
manually including works fixes it:f
```
clang++ -isystem /nix/store/vqc58c85wih3gcxpv8jn8n456b5m77da-gcc-6.4.0/include/c++/6.4.0 -isystem /nix/store/vqc58c85wih3gcxpv8jn8n456b5m77da-gcc-6.4.0/include/c++/6.4.0/x86_64-pc-linux-gnu foo.cpp
```
## Technical details

* System: 17.09.git.5e4faeb (Hummingbird)
* Nix version:  nix-env (Nix) 1.12pre5511_c94f3d55
* Nixpkgs version: 9d74fd3e0730ca7e63016b2573950acb8402d372
* Sandboxing enabled: yes

I attached the output of `bash -x clang++ foo.cpp`
[clang++.txt](https://github.com/NixOS/nixpkgs/files/1254244/clang.txt)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28604
