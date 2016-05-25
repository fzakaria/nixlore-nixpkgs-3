From: "Havvy" <Havvy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildRustPackage fails with Git submodules
Date: Wed, 25 May 2016 05:26:10 +0000
Message-ID: <15687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15687
X-GitHub-Login: Havvy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When trying to build a Rust package that has a dependency that has git submodules (e.g. trying to build `systemd-manager`), the script fails to build, since it's trying to fetch the revision of the submodule for the module itself. Before that, it also fails because there's a `while` loop that's broken. That part is fixed in https://github.com/havvy/nixpkgs/tree/systemd-manager-frozen. But it's only a partial fix.

I'm not going to be pushing anything to `systemd-manager-frozen` until after this issue is fixed, in which case I'll just delete the branch...
### Steps to reproduce

```
git fetch https://github.com/havvy/nixpkgs
cd nixpkgs
git fetch origin systemd-manager-frozen
git checkout FETCH_HEAD
nix-shell . -A systemd-manager --verbose
```

Output:

```
nix-shell /home/havvy/oss/nixpkgs -A systemd-manager --verbose
evaluating file ‘/nix/store/0k16l96cbpbw6b3jkv5vnslr55zykcd0-nix-1.10/share/nix/corepkgs/derivation.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/lib/minver.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/top-level/default.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/lib/default.nix’
|   evaluating file ‘/home/havvy/oss/nixpkgs/lib/trivial.nix’
|   evaluating file ‘/home/havvy/oss/nixpkgs/lib/lists.nix’
|   evaluating file ‘/home/havvy/oss/nixpkgs/lib/strings.nix’
|   evaluating file ‘/home/havvy/oss/nixpkgs/lib/strings-with-deps.nix’
|   evaluating file ‘/home/havvy/oss/nixpkgs/lib/attrsets.nix’
|   evaluating file ‘/home/havvy/oss/nixpkgs/lib/sources.nix’
|   evaluating file ‘/home/havvy/oss/nixpkgs/lib/options.nix’
|   evaluating file ‘/home/havvy/oss/nixpkgs/lib/types.nix’
|   evaluating file ‘/home/havvy/oss/nixpkgs/lib/meta.nix’
|   evaluating file ‘/home/havvy/oss/nixpkgs/lib/debug.nix’
|   evaluating file ‘/home/havvy/oss/nixpkgs/lib/deprecated.nix’
|   evaluating file ‘/home/havvy/oss/nixpkgs/lib/modules.nix’
|   evaluating file ‘/home/havvy/oss/nixpkgs/lib/systems.nix’
|   evaluating file ‘/home/havvy/oss/nixpkgs/lib/customisation.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/stdenv/adapters.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/build-support/trivial-builders.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/top-level/stdenv.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/top-level/all-packages.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/top-level/aliases.nix’
evaluating file ‘/home/havvy/.nixpkgs/config.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/stdenv/default.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/stdenv/linux/default.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/stdenv/generic/default.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/os-specific/linux/systemd-manager/default.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/servers/x11/xorg/default.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/build-support/rust/default.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/lib/platforms.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/default.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/build-support/cc-wrapper/default.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/development/tools/misc/binutils/default.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/development/libraries/glibc/default.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/development/libraries/glibc/common.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/development/compilers/gcc/5/default.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/development/libraries/libelf/default.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/development/libraries/zlib/default.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/tools/misc/coreutils/default.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/development/libraries/acl/default.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/tools/text/gnugrep/default.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/shells/bash/default.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/shells/bash/bash-4.3-patches.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/stdenv/linux/bootstrap/x86_64.nix’
|   evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/stdenv/linux/bootstrap/i686.nix’
evaluating file ‘/nix/store/0k16l96cbpbw6b3jkv5vnslr55zykcd0-nix-1.10/share/nix/corepkgs/fetchurl.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/development/tools/misc/patchelf/default.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/build-support/fetchurl/boot.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/build-support/fetchurl/mirrors.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/development/tools/parsing/bison/3.x.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/development/tools/misc/gnum4/default.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/development/interpreters/perl/default.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/tools/compression/xz/default.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/os-specific/linux/paxctl/default.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/os-specific/linux/kernel-headers/4.4.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/top-level/platforms.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/development/libraries/isl/0.14.1.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/development/tools/misc/texinfo/6.0.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/tools/system/which/default.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/development/libraries/gettext/default.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/development/libraries/gmp/6.x.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/development/libraries/mpfr/default.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/development/libraries/libmpc/default.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/stdenv/common-path.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/development/libraries/attr/default.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/tools/misc/findutils/default.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/tools/text/diffutils/default.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/tools/text/gnused/default.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/development/libraries/pcre/default.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/tools/text/gawk/default.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/development/libraries/libsigsegv/default.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/tools/archivers/gnutar/default.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/tools/compression/gzip/default.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/tools/compression/bzip2/default.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/development/tools/build-managers/gnumake/4.1/default.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/tools/text/gnupatch/default.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/applications/editors/ed/default.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/build-support/fetchzip/default.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/build-support/fetchurl/default.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/tools/networking/curl/default.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/development/libraries/nghttp2/default.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/development/libraries/openssl/default.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/development/libraries/libssh2/default.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/development/tools/misc/pkgconfig/default.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/development/libraries/libev/default.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/tools/archivers/unzip/default.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/applications/version-management/git-and-tools/default.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/applications/version-management/git-and-tools/git/default.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/development/libraries/expat/default.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/tools/archivers/cpio/default.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/build-support/fetchpatch/default.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/tools/text/patchutils/default.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/tools/typesetting/asciidoc/default.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/development/interpreters/python/2.7/default.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/development/interpreters/tcl/8.6.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/development/interpreters/tcl/generic.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/development/libraries/tk/8.6.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/development/libraries/tk/generic.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/development/libraries/xlibs-wrapper/default.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/servers/x11/xorg/overrides.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/development/tools/misc/texinfo/5.2.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/os-specific/linux/procps-ng/default.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/development/libraries/ncurses/default.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/tools/typesetting/xmlto/default.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/development/libraries/libxml2/default.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/development/libraries/libxslt/default.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/data/sgml+xml/schemas/xml-dtd/docbook/4.2.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/data/sgml+xml/schemas/xml-dtd/docbook/generic.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/data/sgml+xml/stylesheets/xslt/docbook-xsl/default.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/tools/misc/getopt/default.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/applications/networking/browsers/w3m/default.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/development/libraries/imlib2/default.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/servers/gpm/default.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/build-support/fetchgit/default.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/tools/networking/openssh/default.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/development/libraries/libedit/default.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/tools/text/groff/default.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/os-specific/linux/pam/default.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/development/tools/parsing/flex/default.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/development/libraries/cracklib/default.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/data/misc/cacert/default.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/development/libraries/nss/default.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/top-level/perl-packages.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/development/perl-modules/generic/default.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/development/libraries/boehm-gc/default.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/tools/misc/man/default.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/tools/misc/less/default.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/tools/typesetting/docbook2x/default.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/tools/text/sgml/opensp/default.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/data/sgml+xml/schemas/xml-dtd/docbook/4.1.2.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/data/sgml+xml/schemas/xml-dtd/docbook/4.3.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/data/sgml+xml/schemas/xml-dtd/docbook/4.5.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/development/tools/build-managers/cargo/default.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/development/tools/build-managers/cargo/common.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/development/tools/build-managers/cargo/snapshot.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/development/compilers/rustc/default.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/development/compilers/rustc/generic.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/tools/misc/file/default.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/development/compilers/llvm/3.7/default.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/development/compilers/llvm/3.7/llvm.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/development/tools/build-managers/cmake/default.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/development/libraries/libarchive/default.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/tools/archivers/sharutils/default.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/development/libraries/lzo/default.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/tools/filesystems/e2fsprogs/default.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/os-specific/linux/util-linux/default.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/development/libraries/libffi/default.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/data/misc/tzdata/default.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/build-support/rust/fetchcargo.nix’
evaluating file ‘/home/havvy/oss/nixpkgs/pkgs/top-level/rust-packages.nix’
these derivations will be built:
  /nix/store/vk5nja02g1z18f3yyd6vj6g6gbb609ci-systemd-manager-0.4.5-fetch.drv
building path(s) ‘/nix/store/4h5ryrn001473gs2iry11ich5va9dnxr-systemd-manager-0.4.5-fetch’
unpacking sources
unpacking source archive /nix/store/7ghs1ki96gwj7p7z5zz2j1gj77rbvnf9-systemd-manager-bdad692e6ed6c8eda525202aa1ff55d4a3adc3d3-src
source root is systemd-manager-bdad692e6ed6c8eda525202aa1ff55d4a3adc3d3-src
installing
Fetching /tmp/nix-build-systemd-manager-0.4.5-fetch.drv-0/systemd-manager-bdad692e6ed6c8eda525202aa1ff55d4a3adc3d3-src to /nix/store/4h5ryrn001473gs2iry11ich5va9dnxr-systemd-manager-0.4.5-fetch
Using rust registry from /nix/store/55m7xnr7vnb4gwlq9ig76831y9ik83jm-rustRegistry-2016-05-12-5b7ac51
    Updating registry `file:///nix/store/55m7xnr7vnb4gwlq9ig76831y9ik83jm-rustRegistry-2016-05-12-5b7ac51`
    Updating git repository `https://github.com/gtk-rs/gtk.git`
    Updating git repository `https://github.com/gtk-rs/gdk.git`
    Updating git repository `https://github.com/gtk-rs/sys`
    Updating git repository `https://github.com/gtk-rs/cairo`
    Updating git repository `https://github.com/gtk-rs/pango`
    Updating git repository `https://github.com/gtk-rs/gio`
    Updating git repository `https://github.com/gtk-rs/glib`
    Updating git repository `https://github.com/gtk-rs/gdk-pixbuf`
 Downloading c_vec v1.0.12 (registry file:///nix/store/55m7xnr7vnb4gwlq9ig76831y9ik83jm-rustRegistry-2016-05-12-5b7ac51)
 Downloading dbus v0.3.3 (registry file:///nix/store/55m7xnr7vnb4gwlq9ig76831y9ik83jm-rustRegistry-2016-05-12-5b7ac51)
 Downloading num-traits v0.1.32 (registry file:///nix/store/55m7xnr7vnb4gwlq9ig76831y9ik83jm-rustRegistry-2016-05-12-5b7ac51)
 Downloading bitflags v0.4.0 (registry file:///nix/store/55m7xnr7vnb4gwlq9ig76831y9ik83jm-rustRegistry-2016-05-12-5b7ac51)
 Downloading quickersort v2.0.1 (registry file:///nix/store/55m7xnr7vnb4gwlq9ig76831y9ik83jm-rustRegistry-2016-05-12-5b7ac51)
 Downloading bitflags v0.5.0 (registry file:///nix/store/55m7xnr7vnb4gwlq9ig76831y9ik83jm-rustRegistry-2016-05-12-5b7ac51)
 Downloading unreachable v0.1.1 (registry file:///nix/store/55m7xnr7vnb4gwlq9ig76831y9ik83jm-rustRegistry-2016-05-12-5b7ac51)
 Downloading void v1.0.2 (registry file:///nix/store/55m7xnr7vnb4gwlq9ig76831y9ik83jm-rustRegistry-2016-05-12-5b7ac51)
 Downloading pkg-config v0.3.8 (registry file:///nix/store/55m7xnr7vnb4gwlq9ig76831y9ik83jm-rustRegistry-2016-05-12-5b7ac51)
 Downloading libc v0.2.11 (registry file:///nix/store/55m7xnr7vnb4gwlq9ig76831y9ik83jm-rustRegistry-2016-05-12-5b7ac51)
List of revs to keep for git db cairo-aa83d52cf017e1f1: 1b494725b1d8e89314bfc06bb112d8b67dde6527
Deleted tag 'v0.0.8' (was 8ebcdec)
Creating git branch b_1b494725b1d8e89314bfc06bb112d8b67dde6527 1b494725b1d8e89314bfc06bb112d8b67dde6527
List of revs to keep for git db gdk-82aa10c2486639af: 26020e81170c94cc3aa736f51b8acbf1241ef15b 11e0e6d1ffcca587f42d91c66064c0c9d21497da d61b5b09b6013465b661475a025e5eef04052270
Deleted tag 'v0.3.0' (was ab36106)
Creating git branch b_26020e81170c94cc3aa736f51b8acbf1241ef15b 26020e81170c94cc3aa736f51b8acbf1241ef15b
fatal: Not a valid branch point: '26020e81170c94cc3aa736f51b8acbf1241ef15b'.
builder for ‘/nix/store/vk5nja02g1z18f3yyd6vj6g6gbb609ci-systemd-manager-0.4.5-fetch.drv’ failed with exit code 1
error: build of ‘/nix/store/vk5nja02g1z18f3yyd6vj6g6gbb609ci-systemd-manager-0.4.5-fetch.drv’ failed
/run/current-system/sw/bin/nix-shell: failed to build all dependencies
```

Note that [gdk](https://github.com/gtk-rs/gdk) has submodules.

The script that is failing is [fetch-cargo-deps](https://github.com/Havvy/nixpkgs/blob/systemd-manager-frozen/pkgs/build-support/rust/fetch-cargo-deps#L109).
## Technical details
- System: 15.09.1253.91371c2 (Dingo)
- Nix version: nix-env (Nix) 1.10
- Nixpkgs version: Some commit from a week ago?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15687
