From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Clang 3.4 is broken by hardening
Date: Thu, 24 Aug 2017 17:13:19 +0000
Message-ID: <28543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28543
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Hardening gives old Clang flags that it cannot handle and fails. A same problem, I imagine, would arise with old GCC versions. A possible solution is to list somewhere what hardening methods are supported and use the list when deciding what hardening to apply. For example:
```
 nixpkgs git:(master) ✗ result/bin/clang++ test.cpp
clang-3.4: error: unknown argument: '-fstack-protector-strong'
clang-3.4: error: unknown argument: '-z'
clang-3.4: error: unknown argument: '-z'
clang-3.4: error: no such file or directory: 'relro'
clang-3.4: error: no such file or directory: 'now'
```
### Steps to reproduce

1. Create a file `test.cpp`:
```
#include <iostream>

int main()
{
  std::cout << "Hello, world!\n";
  return 0;
}
```
2. `clang++ test.cpp`
3. Observe an error.

## Technical details

* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`) 6e200f264444a7d9c23ce06d8ce2eb4043ba9c68
* Sandboxing enabled: (run `grep build-use-sandbox /etc/nix/nix.conf`) yes

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28543
