From: "HugoMartel" <HugoMartel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: cling
Date: Sat, 26 Dec 2026 14:16:33 +0000
Message-ID: <607652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/607652
X-GitHub-Login: HugoMartel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Steps to reproduce

Simply trying to build `cling` on current nixpkgs unstable on x86_64-linux results to a build failure.

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
cling-unwrapped> [  1%] Building CXX object third-party/benchmark/src/CMakeFiles/benchmark.dir/benchmark_name.cc.o
cling-unwrapped> [  1%] Copying clang's __stdarg___va_copy.h...
cling-unwrapped> [  1%] Copying clang's __stdarg_header_macro.h...
cling-unwrapped> [  1%] Copying clang's __stdarg_va_arg.h...
cling-unwrapped> [  1%] Copying clang's __stdarg_va_copy.h...
cling-unwrapped> [  1%] Copying clang's __stdarg_va_list.h...
cling-unwrapped> In file included from /build/source/third-party/benchmark/src/benchmark.cc:15:
cling-unwrapped> /build/source/third-party/benchmark/include/benchmark/benchmark.h:1465:30: error: '__COUNTER__' is a C2y extension [-Werror,-Wc2y-extensions]
cling-unwrapped>  1465 | #if defined(__COUNTER__) && (__COUNTER__ + 1 == __COUNTER__ + 0)
cling-unwrapped>       |                              ^
cling-unwrapped> /build/source/third-party/benchmark/include/benchmark/benchmark.h:1465:49: error: '__COUNTER__' is a C2y extension [-Werror,-Wc2y-extensions]
cling-unwrapped>  1465 | #if defined(__COUNTER__) && (__COUNTER__ + 1 == __COUNTER__ + 0)
```

### Additional context

(small note for hydra jobs,  I either get 500 when I search for packages on my phone, and my laptop only gets the iocaine version of the hydra.nixos.org so I couldn't check if it also failed on unstable builds)

This is apparently due to LLVM 22 having changed the way they handle C2y extension warnings (see https://releases.llvm.org/22.1.0/tools/clang/docs/ReleaseNotes.html#c2y-feature-support for the change and https://github.com/llvm/llvm-project/issues/189645 for an example).

In NixOS 26.11, LLVM 21 is used when now the default is LLVM 23 (and cling uses `clangStdenv` without pinning 21 currently).

The following change seems to be sufficient. Once I will have been able to test a bit more, I will open a PR.
```patch
diff --git a/pkgs/by-name/cl/cling/package.nix b/pkgs/by-name/cl/cling/package.nix
index f6a0f6626e34..5581b79313c2 100644
--- a/pkgs/by-name/cl/cling/package.nix
+++ b/pkgs/by-name/cl/cling/package.nix
@@ -17,7 +17,10 @@
   # can affect the runtime include and lib directories Cling expects, and since
   # Cling builds against a fork of Clang we use Clang as the compiler too for
   # consistency.
-  clangStdenv,
+  # NOTE: LLVM 22 changed how C2y extension warnings are handled which triggers
+  # errors, thus we pin our LLVM toolchain to version 21
+  # https://releases.llvm.org/22.1.0/tools/clang/docs/ReleaseNotes.html#c2y-feature-support
+  llvmPackages_21,
 
   # For runtime C++ standard library
   gcc-unwrapped,
@@ -27,11 +30,11 @@
 
   # Build with libc++ (LLVM) rather than stdlibc++ (GCC).
   # This is experimental and not all features work.
-  useLLVMLibcxx ? clangStdenv.hostPlatform.isDarwin,
+  useLLVMLibcxx ? llvmPackages_21.stdenv.hostPlatform.isDarwin,
 }:
 
 let
-  stdenv = clangStdenv;
+  stdenv = llvmPackages_21.stdenv;
 
   version = "1.3";
 ```

It seems that cling version 1.4 is being developed currently (not yet released) but I haven't been able to test yet if the issue is still present.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.3, NixOS, 26.11 (Zokor), 26.11.20261217.d33083e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.4
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/hugo-nix/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/hugo-nix/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/hugo-nix/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/hugo-nix/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/h705jky1ajy068vnv71wp7dnc30dgkxz-lix-2.95.4/share`
 - nixpkgs: `/nix/store/scg7hi8cv1ca0ryl5vjlqx30z1cd6q8z-source`

### Notify maintainers

@thomasjm 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/607652
