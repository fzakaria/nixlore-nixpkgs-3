From: "AbigailBuccaneer" <AbigailBuccaneer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bear: generated compile_commands.json is polluted by compiler wrapper machinery
Date: Tue, 01 Nov 2016 14:14:41 +0000
Message-ID: <20056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20056
X-GitHub-Login: AbigailBuccaneer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The `bear` tool is supposed to wrap a build script invocation (eg. `bear make`) to record the compile commands into a `compile_commands.json`, which is then consumed by tools.

However, when the compiler used is one of Nix's `gcc`/`clang` compiler wrappers, we end up with multiple results in the `compile_commands.json`. This file was created from compiling a single executable:
```
[
    {
        "command": "c++ -c -o CMakeFiles/bear_test.dir/test.cpp.o /run/user/1000/tmp.bsY0QLdSyj/test.cpp", 
        "directory": "/run/user/1000/tmp.bsY0QLdSyj", 
        "file": "/run/user/1000/tmp.bsY0QLdSyj/test.cpp"
    }, 
    {
        "command": "c++ -c -o CMakeFiles/bear_test.dir/test.cpp.o -B/nix/store/9nw5abnvdw91vrgv1z9x06560nxhyka8-gcc-5.4.0-lib/lib -B/nix/store/1jwkjzrivp541v5ibgzb4wc2avla5zx9-glibc-2.24/lib/ -idirafter /nix/store/s222vly64qrr3l4mqm6n3fsrkprhrnmm-glibc-2.24-dev/include -idirafter /nix/store/psmdlfqys1031hhyjhky4qphgyscmgdg-gcc-5.4.0/lib/gcc/x86_64-unknown-linux-gnu/5.4.0/include-fixed -B/nix/store/9k8fjm8zs3qnbri9fij7l36rkfks6kd0-gcc-wrapper-5.4.0/bin/ -O2 -D_FORTIFY_SOURCE=2 -fstack-protector-strong --param ssp-buffer-size=4 -fPIC -fno-strict-overflow -Wformat -Wformat-security -Werror=format-security /run/user/1000/tmp.bsY0QLdSyj/test.cpp", 
        "directory": "/run/user/1000/tmp.bsY0QLdSyj", 
        "file": "/run/user/1000/tmp.bsY0QLdSyj/test.cpp"
    }
]
```
### Steps to reproduce
```
nix-shell -p cmake -p gcc -p bear
cd "$(mktemp -d)"
cat > CMakeLists.txt <<-EOF
    cmake_minimum_required(VERSION 3.0)
    project(bear_test)
    add_executable(bear_test test.cpp)
EOF
cat > test.cpp <<-EOF
    int main() {
        return 0;
    }
EOF
cmake . && bear make
cat compile_commands.json
```
## Technical details

* System: Description: `Ubuntu 16.04.1 LTS`
* Nix version: `nix-env (Nix) 1.11.4`
* Nixpkgs version: `"17.03pre94694.fa4167c"`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20056
