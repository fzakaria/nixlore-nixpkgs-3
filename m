From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Clang 4.0.1 cannot compile a C++ file
Date: Thu, 24 Aug 2017 17:10:32 +0000
Message-ID: <28542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28542
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

See the title:
```
 nixpkgs git:(master) ✗ result/bin/clang++ test.cpp
test.cpp:1:10: fatal error: 'iostream' file not found
#include <iostream>
         ^~~~~~~~~~
1 error generated.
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

Notice that `clang_34` works.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28542
