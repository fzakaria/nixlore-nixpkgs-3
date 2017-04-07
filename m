From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Using clang is impure
Date: Fri, 07 Apr 2017 02:24:01 +0000
Message-ID: <24697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24697
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Clang has default linker search paths looking for `.so` files in `/usr/lib`. That makes builds impure and even fail if it picks up a library from `/usr/lib` that dynamically links a library to somewhere not in the default linker paths.

It probably has the same problem for the include path.

### Steps to reproduce

`strings /nix/store/path/to/bin/clang | grep /usr/lib`

## Possible solutions

* Patch clang or provide a configure-time option to get rid of these default paths (they are not present in the `gcc` binary either)
* Run clang with the `--sysroot=/nonexistent` argument which will make it not use the default search paths.

Note that I couldn't find `--sysroot` in `man clang` or `clang --help` (but it works and is documented on https://clang.llvm.org/docs/CrossCompilation.html); I could only find `-isysroot` (note: single `-` here) in `--help`, which is likely the solution to the corresponding default include path problem.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24697
