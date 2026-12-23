From: "a4blue" <a4blue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: devenv
Date: Wed, 23 Dec 2026 17:47:28 +0000
Message-ID: <606560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/606560
X-GitHub-Login: a4blue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Steps to reproduce

Last known working commit:
`nix shell github:nixos/nixpkgs/a7630c161f4332cf89e5b87976a79db3079695e1#devenv`
First known failure commit:
`nix shell github:nixos/nixpkgs/21f669586c40eaa47620d2c16cb2849d1ac64725#devenv`

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/ljmqlk73ic3mx8bmcjycllcxygff4zw2-devenv-nix-2.35-source
source root is devenv-nix-2.35-source/./src/libfetchers
separate-debug-info: recording checksum of source files for debug support...
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
mesonConfigurePhase flags: --prefix=/nix/store/dlshj2125asdrp15vpal5jczz8wwih36-nix-fetchers-2.35 --libdir=/nix/store/dlshj2125asdrp15vpal5jczz8wwih36-nix-fetchers-2.35/lib --libexecdir=/nix>
The Meson build system
Version: 1.12.1
Source dir: /build/devenv-nix-2.35-source/src/libfetchers
Build dir: /build/devenv-nix-2.35-source/src/libfetchers/build
Build type: native build
Project name: nix-fetchers
Project version: 2.35
C++ compiler for the host machine: g++ (gcc 16.2.0 "g++ (GCC) 16.2.0")
C++ linker for the host machine: g++ ld.bfd 2.46
Host machine cpu family: x86_64
Host machine cpu: x86_64
Found pkg-config: YES (/nix/store/2cskybzxw58p32k4cynb9qn7ys2b5jw6-pkg-config-wrapper-0.29.2/bin/pkg-config) 0.29.2
Run-time dependency nix-util found: YES 2.35
Run-time dependency nix-store found: YES 2.35
Run-time dependency nlohmann_json found: YES 3.12.0
Run-time dependency libgit2 found: YES 2.0.0
Run-time dependency threads found: YES
Compiler for C++ supports arguments -Wdeprecated-copy: YES
Compiler for C++ supports arguments -Werror=suggest-override: YES
Compiler for C++ supports arguments -Werror=switch: YES
Compiler for C++ supports arguments -Werror=switch-enum: YES
Compiler for C++ supports arguments -Werror=undef: YES
Compiler for C++ supports arguments -Werror=unused-result: YES
Compiler for C++ supports arguments -Werror=sign-compare: YES
Compiler for C++ supports arguments -Werror=return-type: YES
Compiler for C++ supports arguments -Werror=non-virtual-dtor: YES
Compiler for C++ supports arguments -Wignored-qualifiers: YES
Compiler for C++ supports arguments -Wimplicit-fallthrough: YES
Compiler for C++ supports arguments -Wno-deprecated-declarations: YES
Compiler for C++ supports arguments -Wno-interference-size: YES
Compiler for C++ supports arguments -Wno-subobject-linkage: YES
Compiler for C++ supports arguments -Werror=c99-designator: NO
Checking if "using libstdc++" compiles: YES
Checking if "linker can wrap __assert_fail" links: YES
Program python3 found: YES
Program run-clang-tidy found: NO
Did not find CMake 'cmake'
Found CMake: NO
Run-time dependency nix-clang-tidy found: NO  (tried pkg-config and cmake)
Found pkg-config: YES (/nix/store/2cskybzxw58p32k4cynb9qn7ys2b5jw6-pkg-config-wrapper-0.29.2/bin/pkg-config) 0.29.2
Build targets in project: 1

nix-fetchers 2.35

  User defined options
    auto_features: enabled
    b_lto        : true
    bindir       : /nix/store/dlshj2125asdrp15vpal5jczz8wwih36-nix-fetchers-2.35/bin
    buildtype    : release
    includedir   : /nix/store/zqcb2f0x66rhp52nqz2xnaciliprjb0l-nix-fetchers-2.35-dev/include
    infodir      : /nix/store/dlshj2125asdrp15vpal5jczz8wwih36-nix-fetchers-2.35/share/info
    libdir       : /nix/store/dlshj2125asdrp15vpal5jczz8wwih36-nix-fetchers-2.35/lib
    libexecdir   : /nix/store/dlshj2125asdrp15vpal5jczz8wwih36-nix-fetchers-2.35/libexec
    localedir    : /nix/store/dlshj2125asdrp15vpal5jczz8wwih36-nix-fetchers-2.35/share/locale
    mandir       : /nix/store/dlshj2125asdrp15vpal5jczz8wwih36-nix-fetchers-2.35/share/man
    prefix       : /nix/store/dlshj2125asdrp15vpal5jczz8wwih36-nix-fetchers-2.35
    sbindir      : /nix/store/dlshj2125asdrp15vpal5jczz8wwih36-nix-fetchers-2.35/sbin
    wrap_mode    : nodownload

Found ninja-1.13.2 at /nix/store/iknn42k63vb7a5850bapnr5gjqls6jr5-ninja-1.13.2/bin/ninja
Running postconf script '/nix/store/phzh0ymkfypfmmcgcdmj6rhd73iypiax-python3-3.14.10/bin/python3.14 /build/devenv-nix-2.35-source/src/libfetchers/nix-meson-build-support/common/clang-tidy/cl>
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j16
[1/18] Compiling C++ object libnixfetchers.so.2.35.p/fetch-settings.cc.o
[2/18] Compiling C++ object libnixfetchers.so.2.35.p/filtering-source-accessor.cc.o
[3/18] Compiling C++ object libnixfetchers.so.2.35.p/nix-meson-build-support_common_assert-fail_wrap-assert-fail.cc.o
[4/18] Compiling C++ object libnixfetchers.so.2.35.p/input-cache.cc.o
[5/18] Compiling C++ object libnixfetchers.so.2.35.p/path.cc.o
[6/18] Compiling C++ object libnixfetchers.so.2.35.p/attrs.cc.o
[7/18] Compiling C++ object libnixfetchers.so.2.35.p/fetch-to-store.cc.o
[8/18] Compiling C++ object libnixfetchers.so.2.35.p/git-utils.cc.o
FAILED: [code=1] libnixfetchers.so.2.35.p/git-utils.cc.o
g++ -Ilibnixfetchers.so.2.35.p -I. -I.. -Iinclude -I../include -I/nix/store/w7z76ikkspjx8sfcrld8aj3zphxhnp4p-nix-util-2.35-dev/include -I/nix/store/hzydxibz0hrrwd838bccgsh38yiqd0nr-libarchiv>
../git-utils.cc:114:25: error: 'git_status_list' was not declared in this scope; did you mean 'git_status_t'?
  114 | typedef std::unique_ptr<git_status_list, Deleter<git_status_list_free>> StatusList;
      |                         ^~~~~~~~~~~~~~~
      |                         git_status_t
../git-utils.cc:114:50: error: 'git_status_list_free' was not declared in this scope; did you mean 'git_status_free'?
  114 | typedef std::unique_ptr<git_status_list, Deleter<git_status_list_free>> StatusList;
      |                                                  ^~~~~~~~~~~~~~~~~~~~
      |                                                  git_status_free
../git-utils.cc:114:50: error: template argument 1 is invalid
../git-utils.cc:114:70: error: template argument 1 is invalid
  114 | typedef std::unique_ptr<git_status_list, Deleter<git_status_list_free>> StatusList;
      |                                                                      ^~
../git-utils.cc:114:70: error: template argument 2 is invalid
../git-utils.cc: In constructor 'nix::GitRepoImpl::GitRepoImpl(std::filesystem::__cxx11::path, nix::GitRepo::Options)':
../git-utils.cc:311:37: error: too few arguments to function 'int git_odb_backend_pack(git_odb_backend**, const char*, const git_odb_backend_pack_options*)'
  311 |             if (git_odb_backend_pack(&packBackend, (path / "objects").string().c_str()))
      |                 ~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
In file included from ../git-utils.cc:30:
/nix/store/g13ni04iip7imbykbsizqvn55wbg9izl-libgit2-2.0.0-dev/include/git2/odb_backend.h:143:17: note: declared here
  143 | GIT_EXTERN(int) git_odb_backend_pack(
      |                 ^~~~~~~~~~~~~~~~~~~~
../git-utils.cc: In member function 'virtual void nix::GitRepoImpl::flush()':
../git-utils.cc:369:28: error: too many arguments to function 'int git_indexer_new(git_indexer**, const char*, git_indexer_options*)'
  369 |         if (git_indexer_new(Setter(indexer), pack_dir_path.c_str(), 0, nullptr, nullptr))
      |             ~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
In file included from /nix/store/g13ni04iip7imbykbsizqvn55wbg9izl-libgit2-2.0.0-dev/include/git2/odb.h:14,
                 from /nix/store/g13ni04iip7imbykbsizqvn55wbg9izl-libgit2-2.0.0-dev/include/git2/repository.h:13,
                 from ../include/nix/fetchers/git-lfs-fetch.hh:8,
                 from ../git-utils.cc:2:
/nix/store/g13ni04iip7imbykbsizqvn55wbg9izl-libgit2-2.0.0-dev/include/git2/indexer.h:137:17: note: declared here
  137 | GIT_EXTERN(int) git_indexer_new(
      |                 ^~~~~~~~~~~~~~~
../git-utils.cc: In lambda function:
../git-utils.cc:559:78: error: 'GIT_STATUS_WT_DELETED' was not declared in this scope; did you mean 'GIT_STATUS_INDEX_DELETED'?
  559 |             if (!(statusFlags & GIT_STATUS_INDEX_DELETED) && !(statusFlags & GIT_STATUS_WT_DELETED)) {
      |                                                                              ^~~~~~~~~~~~~~~~~~~~~
      |                                                                              GIT_STATUS_INDEX_DELETED
../git-utils.cc: In member function 'virtual nix::GitRepo::WorkdirInfo nix::GitRepoImpl::getWorkdirInfo()':
../git-utils.cc:571:26: error: 'GIT_STATUS_OPT_INCLUDE_UNMODIFIED' was not declared in this scope; did you mean 'GIT_STATUS_INCLUDE_UNMODIFIED'?
  571 |         options.flags |= GIT_STATUS_OPT_INCLUDE_UNMODIFIED;
      |                          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
      |                          GIT_STATUS_INCLUDE_UNMODIFIED
../git-utils.cc:572:26: error: 'GIT_STATUS_OPT_EXCLUDE_SUBMODULES' was not declared in this scope; did you mean 'GIT_STATUS_EXCLUDE_SUBMODULES'?
  572 |         options.flags |= GIT_STATUS_OPT_EXCLUDE_SUBMODULES;
      |                          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
      |                          GIT_STATUS_EXCLUDE_SUBMODULES
../git-utils.cc:573:13: error: 'git_status_foreach_ext' was not declared in this scope; did you mean 'git_attr_foreach_ext'?
  573 |         if (git_status_foreach_ext(*this, &options, &statusCallbackTrampoline, &statusCallback))
      |             ^~~~~~~~~~~~~~~~~~~~~~
      |             git_attr_foreach_ext
[9/18] Compiling C++ object libnixfetchers.so.2.35.p/mercurial.cc.o
[10/18] Compiling C++ object libnixfetchers.so.2.35.p/indirect.cc.o
[11/18] Compiling C++ object libnixfetchers.so.2.35.p/fetchers.cc.o
[12/18] Compiling C++ object libnixfetchers.so.2.35.p/tarball.cc.o
[13/18] Compiling C++ object libnixfetchers.so.2.35.p/registry.cc.o
[14/18] Compiling C++ object libnixfetchers.so.2.35.p/cache.cc.o
[15/18] Compiling C++ object libnixfetchers.so.2.35.p/git-lfs-fetch.cc.o
[16/18] Compiling C++ object libnixfetchers.so.2.35.p/git.cc.o
[17/18] Compiling C++ object libnixfetchers.so.2.35.p/github.cc.o
ninja: build stopped: subcommand failed.
```
### Additional context

AFAIK https://github.com/NixOS/nixpkgs/pull/605333 broke it, it is not yet on unstable but unstable-smallAFAIK https://github.com/NixOS/nixpkgs/pull/605333 broke it, it is not yet on unstable but unstable-small
Hope it helps :)

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 7.3.10, NixOS, 27.05 (Axolotl), 27.05.20261223.fecad10`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.36.1+1`
 - nixpkgs: `/nix/store/v1ym2x7dxjbfja22p85whnapad1fwr25-source`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/606560
