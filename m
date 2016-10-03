From: "stapelberg" <stapelberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: clang is slow on NixOS
Date: Mon, 03 Oct 2016 12:38:36 +0000
Message-ID: <19195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19195
X-GitHub-Login: stapelberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

clang-3.7 on NixOS is slow — compiling a trivial C source code file (`int main() { return 0; }`) takes 0.5s wall-clock time. I also tested gcc on NixOS and clang/gcc on Debian. The issue only affects clang on NixOS.

I noticed this issue when running `configure`:
- `../configure` (defaulting to gcc) takes 9s
- `CC=clang ../configure` takes 54s (!)
### Steps to reproduce
```
[nix-shell:/tmp]$ time gcc -o conftest conftest.c

real    0m0.150s
user    0m0.119s
sys 0m0.026s

[nix-shell:/tmp]$ time clang -o conftest conftest.c

real    0m0.610s
user    0m0.578s
sys 0m0.027s

[nix-shell:/tmp]$ cat conftest.c
int main() {
    return 0;
}

[nix-shell:/tmp]$ clang --version
clang version 3.7.1 (tags/RELEASE_371/final)
Target: x86_64-unknown-linux-gnu
Thread model: posix
```
Notably, this is not reproducible on Debian:
```
debian $ time clang-3.7 -o conftest conftest.c
clang-3.7 -o conftest conftest.c  0,02s user 0,01s system 83% cpu 0,034 total
debian $ time gcc -o conftest conftest.c  
gcc -o conftest conftest.c  0,03s user 0,01s system 87% cpu 0,051 total
debian $ clang-3.7 --version
Debian clang version 3.7.1-2 (tags/RELEASE_371/final) (based on LLVM 3.7.1)
Target: x86_64-pc-linux-gnu
Thread model: posix
```
## Technical details
- System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)

17.03pre92039.adfcc2d (Gorilla)
- Nix version: (run `nix-env --version`)

nix-env (Nix) 1.11.4
- Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)

"17.03pre92039.adfcc2d"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19195
