From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: meson support for clang broken
Date: Thu, 03 May 2018 17:57:07 +0000
Message-ID: <39936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39936
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

meson's setup-hook.sh [sets `CC=@cc@/bin/cc CXX=@cc@/bin/c++`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/build-managers/meson/setup-hook.sh#L26), clobbering the values provided by the stdenv. This (silently?) breaks `clangStdenv` and, because gcc doesn't support `-stdlib=libc++`, noisily breaks `libcxxStdenv`.

This was introduced by 284f75a258e0f766b8b5d047c486f11c4c4e102d (cc @shlevy). Never having touched the crosscompilation infrastructure before, I'm not sure what the intended behavior here is, let alone the correct way to do it, but it probably shouldn't be forcing everything to use some arbitrary gcc.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39936
