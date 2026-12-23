From: "spotdemo4" <spotdemo4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `pkgsCross.mingwW64.abseil-cpp` and `pkgsCross.mingw32.abseil-cpp`
Date: Wed, 23 Dec 2026 03:21:26 +0000
Message-ID: <338152.c7977731925@nixpkgs.nixlore.dev>
In-Reply-To: <338152@nixpkgs.nixlore.dev>
References: <338152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338152#issuecomment-7977731925
X-GitHub-Login: spotdemo4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This still fails on master (1b7a100df685) with `abseil-cpp` 20260817.0, but it can be fixed in Nixpkgs. The toolchain uses the mcf thread model, so it doesn't bring `pthread.h` itself, but `windows.pthreads` provides it and works alongside mcf.

There are three separate problems:

1. **`pthread.h` is missing.** Adding `windows.pthreads` fixes that. It should go in `propagatedBuildInputs`, because Abseil's CMake config calls `find_dependency(Threads)`, and dependents of a static Abseil have to link pthreads too.
2. **`O_NONBLOCK` is not declared** (new in 20260817.0). It is fixed on Abseil's main branch by https://github.com/abseil/abseil-cpp/commit/ddbdebc6c8fd305597fe03a0fc00411cf09801b0, but not in a release yet. The `time_zone_info.cc` part of that commit applies to 20260817.0.
3. **`out` is not allowed to refer to `gtest`** (`abseil-cpp_202608` only). `postInstall` moves the two test helper libraries from `lib` to the `testing` output, but on MinGW their DLLs are in `bin`, so they stay in `out`.

Patch for `abseil-cpp_202608`
```diff
@@ inputs @@
   fetchFromGitHub,
+  fetchpatch,
   cmake,
   fixDarwinDylibNames,
   gtest,
+  windows,
@@ after src @@
+  patches = lib.optionals stdenv.hostPlatform.isMinGW [
+    # Windows has no O_NONBLOCK. Remove with the next release.
+    (fetchpatch {
+      name = "define-missing-O_NONBLOCK.patch";
+      url = "https://github.com/abseil/abseil-cpp/commit/ddbdebc6c8fd305597fe03a0fc00411cf09801b0.patch";
+      includes = [ "absl/time/internal/cctz/src/time_zone_info.cc" ];
+      hash = "sha256-VaTXhByDs5SnPz++jHLWqyh6a3nIVZjgLUBR5rbOD9U=";
+    })
+  ];
@@ after buildInputs @@
+  # Abseil uses pthreads on MinGW, and its CMake config looks for them again
+  propagatedBuildInputs = lib.optionals stdenv.hostPlatform.isMinGW [ windows.pthreads ];
@@ end of postInstall @@
     done
+  ''
+  # DLLs are installed to bin, only their import libraries to lib
+  + lib.optionalString (stdenv.hostPlatform.isMinGW && !static) ''
+    for lib in scoped_mock_log status_matchers; do
+      moveToOutput "bin/libabsl_$lib.dll" "$testing"
+      substituteInPlace $out/lib/cmake/absl/abslTargets-*.cmake \
+        --replace-fail "$out/bin/libabsl_$lib." "$testing/bin/libabsl_$lib."
+    done
   '';
```
With it, `abseil-cpp` and `protobuf` build for `mingwW64`, `mingw32`, `mingw-ucrt-x86_64` and `mingw-ucrt-aarch64`, and the `mingw-ucrt-x86_64` `protoc.exe` runs under Wine. The patch only applies to MinGW, so it shouldn't rebuild anything for other platforms.

For the other versions, on `mingw-ucrt-x86_64`:

- 202505, 202508, 202601 and 202605 only need the pthreads change.
- 202401 and 202407 still fail with it, with redefinition errors in mingw-w64's `windows.foundation.h`. I haven't looked into those.

A shared `protobuf` builds, but programs can't link its `libprotoc` because of a separate upstream bug: https://github.com/protocolbuffers/protobuf/issues/32399.

I used an AI tool (Claude Code) to investigate this and to write this comment and the patch.
