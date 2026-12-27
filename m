From: "jy549883" <jy549883@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ladybird
Date: Sun, 27 Dec 2026 23:14:21 +0000
Message-ID: <608265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/608265
X-GitHub-Login: jy549883
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227231421.ZbqgeKg2CUXQ6vkOIGQ1jnyZJEComWU1HkMlzyr8GdQ@z>

### Nixpkgs version

- Unstable (27.05)

### Describe the bug

When I try to install using `nix profile add 'nixpkgs#ladybird` from the unstable branch I get a build error on openSUSE Slowroll.

### Steps to reproduce

Try to install it to a profile.  In this case it is a multi-user profile, thus the use of `sudo`.

```
❯sudo -H nix registry add --registry /etc/nix/registry.json \
        nixpkgs-unstable github:NixOS/nixpkgs/nixpkgs-unstable

❯sudo -H env NIXPKGS_ALLOW_UNFREE=1 \
      nix profile add --refresh --impure --profile /nix/var/nix/profiles/shared \
      'nixpkgs-unstable#ladybird'
```


### Minimal reproducer

```nix
sudo -H nix registry add --registry /etc/nix/registry.json nixpkgs-unstable github:NixOS/nixpkgs/nixpkgs-unstable

nix build --refresh --impure --profile /nix/var/nix/profiles/shared --print-out-paths \
∙         'nixpkgs-unstable#ladybird'

error: Cannot build '/nix/store/yq85kldxyfx6zwfcr9q40wdlnj0pvza9-ladybird-0-unstable-2026-11-01.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/1sb2y148ra86qmpp56fqxrnxwbikqcxz-ladybird-0-unstable-2026-11-01
       Last 25 log lines:
       > [191/3042] Linking CXX shared library lib/liblagom-crypto.so.0.1.0
       > [192/3042] Creating library symlink lib/liblagom-crypto.so.0 lib/liblagom-crypto.so
       > [193/3042] Building CXX object Libraries/LibTest/CMakeFiles/LibTestMain.dir/AssertionHandler.cpp.o
       > [194/3042] Building CXX object Libraries/LibSyntax/CMakeFiles/LibSyntax.dir/Document.cpp.o
       > [195/3042] Building CXX object Libraries/LibDiff/CMakeFiles/LibDiff.dir/Format.cpp.o
       > [196/3042] Linking CXX shared library lib/liblagom-syntax.so.0.1.0
       > [197/3042] Creating library symlink lib/liblagom-syntax.so.0 lib/liblagom-syntax.so
       > [198/3042] Building CXX object Libraries/LibDiff/CMakeFiles/LibDiff.dir/Generator.cpp.o
       > [199/3042] Linking CXX shared library lib/liblagom-diff.so.0.1.0
       > [200/3042] Creating library symlink lib/liblagom-diff.so.0 lib/liblagom-diff.so
       > [201/3042] Generating LibWeb bindings
       > [202/3042] Building CXX object Libraries/LibXML/CMakeFiles/LibXML.dir/Parser/Parser.cpp.o
       > [203/3042] Linking CXX shared library lib/liblagom-xml.so.0.1.0
       > [204/3042] Creating library symlink lib/liblagom-xml.so.0 lib/liblagom-xml.so
       > [205/3042] Building CXX object Libraries/LibTest/CMakeFiles/LibTestMain.dir/TestMain.cpp.o
       > [206/3042] Building Rust crate libtextcodec_rust
       > [207/3042] Generating RustFFI.h
       > FAILED: [code=1] Libraries/LibTextCodec/RustFFI.h /build/source/build/Libraries/LibTextCodec/RustFFI.h
       > cd /build/source/build/Libraries/LibTextCodec && /nix/store/qx62rvc5zdmfg4dq0a9rxgmj493rh688-cmake-4.5.1/bin/cmake -DCARGO_BUILD_SCRIPT_DIR=/build/source/build/cargo/build/x86_64-unknown-linux-gnu/release/build -DCRATE_NAME=libtextcodec_rust -DFFI_HEADER=RustFFI.h -DFFI_OUTPUT_DIR=/build/source/build/Libraries/LibTextCodec -P /build/source/Meta/CMake/sync_rust_ffi_header.cmake
       > CMake Error at /build/source/Meta/CMake/sync_rust_ffi_header.cmake:46 (message):
       >   Failed to find RustFFI.h in Cargo build output for libtextcodec_rust
       >
       >
       > [208/3042] Building Rust crate libunicode_rust
       > ninja: build stopped: subcommand failed.
       For full logs, run:
         nix log /nix/store/yq85kldxyfx6zwfcr9q40wdlnj0pvza9-ladybird-0-unstable-2026-11-01.drv
```

### Expected behaviour

To build and install the package from the unstable branch. 

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

This is for my multi-user profile that is stored at /nix/var/nix/profiles/shared.

It installs fine from the 26.11 branch.

```
Nix: 2.35.6
Operating System: openSUSE Tumbleweed-Slowroll 20261201
KDE Plasma Version: 6.8.4
KDE Frameworks Version: 6.32.0
Qt Version: 6.12.1
Kernel Version: 7.3.8-1-default (64-bit)
Graphics Platform: Wayland
Processors: 16 × Intel® Core™ Ultra 7 255H
Memory: 32 GiB of RAM (30.7 GiB usable)
Graphics Processor: Intel® Graphics
Manufacturer: System76
Product Name: Meerkat
System Version: meer10
```


### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.8-1-default, openSUSE Tumbleweed-Slowroll, noversion, nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
find: '/nix/var/nix/profiles/per-user': No such file or directory

NOTE: My profile is at /nix/var/nix/profiles/shared
The missing information is below:

- channels(root): `nixos-26.11, nixos-unstable`
- nixpkgs: `/nix/store/6gimgd9bdqwxsl3fsdwpnp34rzb1gnqh-nixpkgs-26.11/nixpkgs/`
- nixpkgs-unstable: `/nix/store/drfiq50297z3cdr228yvm9rx91d90bjd-nixpkgs-unstable/nixpkgs-unstable/`

### Notify maintainers

@fgaz @06kellyjac @schembriaiden

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/608265
