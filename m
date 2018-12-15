From: "fghibellini" <fghibellini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: clang on OSX doesn't output DWARF symbols like the one shipped with OSX
Date: Sat, 15 Dec 2018 02:29:58 +0000
Message-ID: <52148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52148
X-GitHub-Login: fghibellini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

clang installed through nix doesn't correctly output DWARF data.

### Steps to reproduce
```
$ cat > main.c <<EOF
#include <stdio.h>

int main() {
  printf("hello world");
}
EOF

$nix-shell -p clang --run 'clang --version'
clang version 5.0.2 (tags/RELEASE_502/final)
Target: x86_64-apple-darwin17.7.0
Thread model: posix
InstalledDir: /nix/store/1vxvyrgjg869fh4makyzh7qjip96i1hv-clang-5.0.2/bin

$ nix-shell -p clang --run 'clang -g -o run main.c'
$ ls
main.c   run

$ clang --version
Apple LLVM version 10.0.0 (clang-1000.10.44.4)
Target: x86_64-apple-darwin17.7.0
Thread model: posix
InstalledDir: /Library/Developer/CommandLineTools/usr/bin

$ clang -g -o run main.c
$ ls
main.c   run   run.dSYM
```
## Technical details

- system: `"x86_64-darwin"`
 - host os: `Darwin 17.7.0, macOS 10.13.6`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.1.3`
 - channels(fghibellini): `"nixpkgs-19.03pre160749.3a393eecafb, nixpkgs-darwin-18.09pre153120.8992f529d75"`
 - nixpkgs: `/Users/fghibellini/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/52148
