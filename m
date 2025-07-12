From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request intel oneapi
Date: Sat, 12 Jul 2025 23:50:01 +0000
Message-ID: <74148.c3066266892@nixpkgs.nixlore.dev>
In-Reply-To: <74148@nixpkgs.nixlore.dev>
References: <74148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74148#issuecomment-3066266892
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@izelnakri I assume you weren't hitting enough surface-area of oneAPI. When trying to use `autoPatchelfHook` on my recipe, I ended up with a good number of dependencies to satisfy them all (3 of those were legacy dependencies I had to pull from nixpkgs git history).

Barring libz.so.1 (which nearly everything in OneAPI seems to require), here's the required libraries of OneAPI according to patchelf plus some grouping:
```
advisor:
  - libasound.so.2
  - libatk-1.0.so.0
  - libatk-bridge-2.0.so.0
  - libatspi.so.0
  - libbz2.so.1
  - libcairo.so.2
  - libcrypt.so.1
  - libcups.so.2
  - libdbus-1.so.3
  - libdrm.so.2
  - libexpat.so.1
  - libffi.so.6
  - libfontconfig.so.1
  - libfreetype.so.6
  - libgbm.so.1
  - libgdbm_compat.so.4
  - libgdbm.so.4
  - libgdk_pixbuf-2.0.so.0
  - libgdk-x11-2.0.so.0
  - libgio-2.0.so.0
  - libglib-2.0.so.0
  - libgobject-2.0.so.0
  - libgthread-2.0.so.0
  - libgtk-x11-2.0.so.0
  - libncursesw.so.5
  - libnspr4.so
  - libnss3.so
  - libnssutil3.so
  - libpanelw.so.5
  - libpango-1.0.so.0
  - libpangocairo-1.0.so.0
  - libpangoft2-1.0.so.0
  - libsmime3.so
  - libsqlite3.so.0
  - libtinfo.so.5
  - libudev.so.1
  - libuuid.so.1
  - libX11.so.6
  - libxcb.so.1
  - libXcomposite.so.1
  - libXdamage.so.1
  - libXext.so.6
  - libXfixes.so.3
  - libxkbcommon.so.0
  - libXrandr.so.2
  - libXxf86vm.so.1

compiler:
  - libze_loader.so.1

debugger:
  - libze_loader.so.1

mpi:
  - libefa.so.1
  - libibverbs.so.1
  - libnuma.so.1
  - libpsm2.so.2
  - librdmacm.so.1
  - libucp.so.0
  - libuuid.so.1
  - libze_loader.so.1

pti:
  - libze_loader.so.1

vtune:
  - libasound.so.2
  - libatk-1.0.so.0
  - libatk-bridge-2.0.so.0
  - libatspi.so.0
  - libbz2.so.1
  - libcairo.so.2
  - libcrypt.so.1
  - libcups.so.2
  - libdbus-1.so.3
  - libdrm.so.2
  - libelf.so.1
  - libexpat.so.1
  - libffi.so.6
  - libgbm.so.1
  - libgdbm_compat.so.4
  - libgdbm.so.4
  - libgio-2.0.so.0
  - libglib-2.0.so.0
  - libgobject-2.0.so.0
  - libgtk-3.so.0
  - libncursesw.so.5
  - libnspr4.so
  - libnss3.so
  - libnssutil3.so
  - libopencl-clang.so.14
  - libpanelw.so.5
  - libpango-1.0.so.0
  - libsmime3.so
  - libsqlite3.so.0
  - libtinfo.so.5
  - libudev.so.1
  - libuuid.so.1
  - libX11.so.6
  - libxcb.so.1
  - libXcomposite.so.1
  - libXdamage.so.1
  - libXext.so.6
  - libXfixes.so.3
  - libxkbcommon.so.0
  - libXrandr.so.2
```
Or, by nix package:
```nix
[
  level-zero
  zlib
  gcc
]
++ lib.optionals components_used.mpi [
  rdma-core
  numactl
  libpsm2
  ucx
  libuuid
]
++ lib.optionals components_used.ui [
  alsa-lib
  at-spi2-atk
  bzip2
  cairo
  libxcrypt-legacy
  cups.lib
  dbus.lib
  libdrm
  expat
  libffi_3_2_1 # Not in nixpkgs
  libgbm
  gdbm_1_13 # Not in nixpkgs
  glib
  ncurses5
  nspr
  nss
  pango
  sqlite
  systemd # For libudev
  libuuid
  xorg.libX11
  xorg.libxcb
  xorg.libXcomposite
  xorg.libXdamage
  xorg.libXext
  xorg.libXfixes
  xorg.libXrandr
  libxkbcommon
]
++ lib.optionals components_used.vtune [
  elfutils
  gtk3
  opencl-clang_14 # Not in nixpkgs
  xdg-utils
]
++ lib.optionals components_used.advisor [
  fontconfig
  freetype
  gdk-pixbuf
  gtk2
  xorg.libXxf86vm
];
```
The vast majority is getting pulled in by VTune and Advisor GUIs.

Given that there's 3 legacy dependencies required, does anyone know the best/recommended way to handle that in nixpkgs?
Specifically: `opencl-clang` 14 (vs 15), `libffi` 3.2.1 (vs 3.4.8), `gdbm` 1.13 (vs 1.25).

I was able to get the installer to run with sandboxing with some trickery using `buildFHSEnv`.

Also noteworthy, afaict the Base Kit is a strict subset of the HPC Kit, adding

*   Intel® Fortran Compiler
*   Intel® oneAPI Threading Building Blocks (oneTBB)
*   Intel® MPI Library
*   Intel® SHMEM

and removing nothing. It weights nearly the exact same as the Base Kit. Am I missing something here, or is the Base Kit basically redundant?

Once I clean up my derivation a bit I'll open a PR, unless you'd like to @bzizou, @izelnakri ?
