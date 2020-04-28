From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Make Meson aware of include directories and library paths
Date: Tue, 28 Apr 2020 00:36:54 +0000
Message-ID: <86159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86159
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Boost does not support `pkg-config`, so to link against it, we rely on CC wrapper passing `-isystem ${boost.dev}/include` to the compiler and LD wrapper passing `-L${boost}/lib` to the linker to make them find Boost.

Meson 0.54.0 [no longer](https://github.com/mesonbuild/meson/pull/6602) uses the compiler to check for the presence of the Boost libraries so it cannot find them. Meson would need to know the include paths but extracting them from the compiler is [not very easy](https://stackoverflow.com/questions/11946294/dump-include-paths-from-g).

It would be nice to let Meson know about the available include paths using either environment variables like `CPATH` ([clang](https://clang.llvm.org/docs/CommandGuide/clang.html#environment), [gcc](https://gcc.gnu.org/onlinedocs/gcc/Environment-Variables.html)) and `LIBRARY_PATH` ([gcc](https://gcc.gnu.org/onlinedocs/gcc/Environment-Variables.html)), or preferably a field in the cross file.

cc @Ericson2314

---
GitHub: https://github.com/NixOS/nixpkgs/issues/86159
