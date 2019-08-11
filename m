From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: How to use pkg-config with split-outputs for static libs?
Date: Sun, 11 Aug 2019 02:21:52 +0000
Message-ID: <66461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66461
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`zlib` has an output `.static` that contains `libz.a`.

The `zlib.pc` file is in the `.dev` output. It contains e.g.:

```
prefix=/nix/store/lhngda6cn951z68v5rlh4dni6bb5sjw1-zlib-1.2.11
exec_prefix=${prefix}
libdir=${exec_prefix}/lib
sharedlibdir=${libdir}
includedir=/nix/store/mgzvrln0qd50r226cb3bf6v3xw2sd2q5-zlib-1.2.11-dev/include

Name: zlib
Description: zlib compression library
Version: 1.2.11

Requires:
Libs: -L${libdir} -L${sharedlibdir} -lz
Cflags: -I${includedir}
```

As you can see, the `libdir` is the one to the non-static output (normal `.out`), which contains only the `.so` files, not `libz.a`, as that's in the `.static` output.

Now, how downstream packages like `curl` find `libz.a` via `pkg-config --static --libs zlib`, given that the `zlib.pc` contains neither `Libs.private` (which is where static lib `-l` flags go) nor an actual `prefix`/`libdir` that contains `.a` files?

As a result, when trying to build a static `curl` executable (using `makeFlags = [ "LDFLAGS=-all-static" ];` in curl's derivation), it fails with a linker error about zlib functions missing, because it couldn't find `libz.a` via `pkg-config` (while it *can* find libraries that have `.a` and `.so` in the same non-split output).

**How are we supposed to deal make static split-outputs such that `pkg-config` still finds them?**

Similarly, if you use `curl.override { zlib = zlib.static }`, then because that `zlib.static` is put into `curl`'s `propagatedBuildInputs` (and `.static` doesn't seem to have an automatic "fallback" to the `.dev` output), no `.pc` file is found at all, causing `./configure` to fail silently with

```
checking for zlib options with pkg-config... no
checking for inflateEnd in -lz... yes
checking zlib.h usability... no
checking zlib.h presence... no
checking for zlib.h... no
configure: WARNING: configure found only the libz lib, not the header file!
```

with and continuing past this error, in the end simply not passing `-lz` as linker flags.

This can be fixed by adding `( if zlibSupport then "--with-zlib=${zlib.dev}" else "--without-zlib" )` into the [section of `--with-*` stuff](https://github.com/NixOS/nixpkgs/blob/4557b9f1f50aa813ae673fe6fcd30ca872968947/pkgs/tools/networking/curl/default.nix#L72), but this seems against the whole idea of using `pkg-config` as a tool that remembers what static linker flags have to be passed (because for static linking you have to pass all `-l` flags, also those to dependencies of your dependencies).

---

CC @matthewbauer @Ericson2314 @dtzWill

---
GitHub: https://github.com/NixOS/nixpkgs/issues/66461
