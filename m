From: "Rhys-T" <Rhys-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: llama-cpp with vulkanSupport - tries to fetch shaderc sources at build time
Date: Fri, 25 Dec 2026 18:49:07 +0000
Message-ID: <607336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/607336
X-GitHub-Login: Rhys-T
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Steps to reproduce

`nix-build <nixpkgs> -A llama-cpp-vulkan`
_or_
`nix build 'nixpkgs#llama-cpp-vulkan'`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

[`x86_64-linux`](https://hydra.nixos.org/build/358255444), [`aarch64-linux`](https://hydra.nixos.org/build/358255442), [`aarch64-darwin`](https://hydra.nixos.org/build/358255443)

### Relevant log output
```console
[…]
[38/653] Performing configure step for 'ggml-vulkan-shaderc-build'
FAILED: [code=1] ggml/src/ggml-vulkan/ggml-vulkan-shaderc-build-prefix/src/ggml-vulkan-shaderc-build-stamp/ggml-vulkan-shaderc-build-configure /build/source/build/ggml/src/ggml-vulkan/ggml-vulkan-shaderc-build-prefix/src/ggml-vulkan-shaderc-build-stamp/ggml-vulkan-shaderc-build-configure 
cd /build/source/build/vk-shaderc && /nix/store/qx62rvc5zdmfg4dq0a9rxgmj493rh688-cmake-4.5.1/bin/cmake -C /build/source/build/ggml/src/ggml-vulkan/shaderc-toolchain.cmake -DGGML_VK_SHADERC_ARCHIVE_PREFIX:STRING=lib -GNinja -S /build/source/ggml/src/ggml-vulkan/cmake/shaderc -B /build/source/build/vk-shaderc && /nix/store/qx62rvc5zdmfg4dq0a9rxgmj493rh688-cmake-4.5.1/bin/cmake -E touch /build/source/build/ggml/src/ggml-vulkan/ggml-vulkan-shaderc-build-prefix/src/ggml-vulkan-shaderc-build-stamp/ggml-vulkan-shaderc-build-configure
loading initial cache file /build/source/build/ggml/src/ggml-vulkan/shaderc-toolchain.cmake
-- The C compiler identification is GNU 16.2.0
-- The CXX compiler identification is GNU 16.2.0
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/xpr2di452kmp3a60inpzr51drpfd9gxw-gcc-wrapper-16.2.0/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/xpr2di452kmp3a60inpzr51drpfd9gxw-gcc-wrapper-16.2.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
[1/9] Creating directories for 'shaderc-populate'
[1/9] Performing download step (download, verify and extract) for 'shaderc-populate'
-- Downloading...
   dst='/build/source/build/vk-shaderc/_deps/shaderc-subbuild/shaderc-populate-prefix/src/archive.tar'
   timeout='none'
   inactivity timeout='none'
-- Using src='https://codeload.github.com/google/shaderc/tar.gz/b64fd42c4a2a9d501c47aca5d3571f7673a5e9cc'
-- Retrying...
-- Using src='https://codeload.github.com/google/shaderc/tar.gz/b64fd42c4a2a9d501c47aca5d3571f7673a5e9cc'
-- Retry after 5 seconds (attempt #2) ...
-- Using src='https://codeload.github.com/google/shaderc/tar.gz/b64fd42c4a2a9d501c47aca5d3571f7673a5e9cc'
-- Retry after 5 seconds (attempt #3) ...
-- Using src='https://codeload.github.com/google/shaderc/tar.gz/b64fd42c4a2a9d501c47aca5d3571f7673a5e9cc'
-- Retry after 15 seconds (attempt #4) ...
-- Using src='https://codeload.github.com/google/shaderc/tar.gz/b64fd42c4a2a9d501c47aca5d3571f7673a5e9cc'
-- Retry after 60 seconds (attempt #5) ...
-- Using src='https://codeload.github.com/google/shaderc/tar.gz/b64fd42c4a2a9d501c47aca5d3571f7673a5e9cc'
CMake Error at shaderc-subbuild/shaderc-populate-prefix/src/shaderc-populate-stamp/download-shaderc-populate.cmake:163 (message):
  Each download failed!

    error: downloading 'https://codeload.github.com/google/shaderc/tar.gz/b64fd42c4a2a9d501c47aca5d3571f7673a5e9cc' failed
          status_code: 6
          status_string: "Could not resolve hostname"
          log:
          --- LOG BEGIN ---
          Could not resolve host: codeload.github.com

  Could not resolve host: codeload.github.com

  Could not resolve: codeload.github.com:443

  closing connection #0



          --- LOG END ---
          error: downloading 'https://codeload.github.com/google/shaderc/tar.gz/b64fd42c4a2a9d501c47aca5d3571f7673a5e9cc' failed
          status_code: 6
          status_string: "Could not resolve hostname"
          log:
          --- LOG BEGIN ---
          Could not resolve host: codeload.github.com

  Could not resolve host: codeload.github.com

  Could not resolve: codeload.github.com:443

  closing connection #0



          --- LOG END ---
          error: downloading 'https://codeload.github.com/google/shaderc/tar.gz/b64fd42c4a2a9d501c47aca5d3571f7673a5e9cc' failed
          status_code: 6
          status_string: "Could not resolve hostname"
          log:
          --- LOG BEGIN ---
          Could not resolve host: codeload.github.com

  Could not resolve host: codeload.github.com

  Could not resolve: codeload.github.com:443

  closing connection #0



          --- LOG END ---
          error: downloading 'https://codeload.github.com/google/shaderc/tar.gz/b64fd42c4a2a9d501c47aca5d3571f7673a5e9cc' failed
          status_code: 6
          status_string: "Could not resolve hostname"
          log:
          --- LOG BEGIN ---
          Could not resolve host: codeload.github.com

  Could not resolve host: codeload.github.com

  Could not resolve: codeload.github.com:443

  closing connection #0



          --- LOG END ---
          error: downloading 'https://codeload.github.com/google/shaderc/tar.gz/b64fd42c4a2a9d501c47aca5d3571f7673a5e9cc' failed
          status_code: 6
          status_string: "Could not resolve hostname"
          log:
          --- LOG BEGIN ---
          Could not resolve host: codeload.github.com

  Could not resolve host: codeload.github.com

  Could not resolve: codeload.github.com:443

  closing connection #0



          --- LOG END ---
          error: downloading 'https://codeload.github.com/google/shaderc/tar.gz/b64fd42c4a2a9d501c47aca5d3571f7673a5e9cc' failed
          status_code: 6
          status_string: "Could not resolve hostname"
          log:
          --- LOG BEGIN ---
          Could not resolve host: codeload.github.com

  Could not resolve host: codeload.github.com

  Could not resolve: codeload.github.com:443

  closing connection #0



          --- LOG END ---
          
    


FAILED: [code=1] shaderc-populate-prefix/src/shaderc-populate-stamp/shaderc-populate-download /build/source/build/vk-shaderc/_deps/shaderc-subbuild/shaderc-populate-prefix/src/shaderc-populate-stamp/shaderc-populate-download 
cd /build/source/build/vk-shaderc/_deps && /nix/store/qx62rvc5zdmfg4dq0a9rxgmj493rh688-cmake-4.5.1/bin/cmake -DCMAKE_MESSAGE_LOG_LEVEL=VERBOSE -P /build/source/build/vk-shaderc/_deps/shaderc-subbuild/shaderc-populate-prefix/src/shaderc-populate-stamp/download-shaderc-populate.cmake && /nix/store/qx62rvc5zdmfg4dq0a9rxgmj493rh688-cmake-4.5.1/bin/cmake -DCMAKE_MESSAGE_LOG_LEVEL=VERBOSE -P /build/source/build/vk-shaderc/_deps/shaderc-subbuild/shaderc-populate-prefix/src/shaderc-populate-stamp/verify-shaderc-populate.cmake && /nix/store/qx62rvc5zdmfg4dq0a9rxgmj493rh688-cmake-4.5.1/bin/cmake -DCMAKE_MESSAGE_LOG_LEVEL=VERBOSE -P /build/source/build/vk-shaderc/_deps/shaderc-subbuild/shaderc-populate-prefix/src/shaderc-populate-stamp/extract-shaderc-populate.cmake && /nix/store/qx62rvc5zdmfg4dq0a9rxgmj493rh688-cmake-4.5.1/bin/cmake -E touch /build/source/build/vk-shaderc/_deps/shaderc-subbuild/shaderc-populate-prefix/src/shaderc-populate-stamp/shaderc-populate-download
ninja: build stopped: subcommand failed.

CMake Error at /nix/store/qx62rvc5zdmfg4dq0a9rxgmj493rh688-cmake-4.5.1/share/cmake-4.5/Modules/FetchContent.cmake:1933 (message):
  Build step for shaderc failed: 1
Call Stack (most recent call first):
  /nix/store/qx62rvc5zdmfg4dq0a9rxgmj493rh688-cmake-4.5.1/share/cmake-4.5/Modules/FetchContent.cmake:1622 (__FetchContent_populateSubbuild)
  /nix/store/qx62rvc5zdmfg4dq0a9rxgmj493rh688-cmake-4.5.1/share/cmake-4.5/Modules/FetchContent.cmake:2160:EVAL:2 (__FetchContent_doPopulation)
  /nix/store/qx62rvc5zdmfg4dq0a9rxgmj493rh688-cmake-4.5.1/share/cmake-4.5/Modules/FetchContent.cmake:2160 (cmake_language)
  /nix/store/qx62rvc5zdmfg4dq0a9rxgmj493rh688-cmake-4.5.1/share/cmake-4.5/Modules/FetchContent.cmake:2401 (__FetchContent_Populate)
  CMakeLists.txt:16 (FetchContent_MakeAvailable)
  CMakeLists.txt:36 (ggml_vk_shaderc_source)


-- Configuring incomplete, errors occurred!
[39/653] Building CXX object ggml/src/CMakeFiles/ggml-cpu-x64.dir/ggml-cpu/ops.cpp.o
ninja: build stopped: subcommand failed.
```
### Additional context

This has been happening since the `llama-cpp` package was updated to 1.2.0. It seems to be the result of ggml-org/llama.cpp#33639: `shaderc` now gets built into llama.cpp, so that it can compile shaders at runtime. So it tries to download the source code for `shaderc` during the build, which of course fails because of the sandbox.

(Disclosure: I originally ran into this on an `x86_64-darwin` machine, attempting to backport the 1.2.0 derivation to Nixpkgs 26.05 using an overlay. But I've confirmed that it happens on unstable on supported platforms too.)

I'm trying to figure out how best to fix this. [llama.cpp's own derivation](https://github.com/ggml-org/llama.cpp/blob/v1.2.0/.devops/nix/package.nix) loads [`ggml/src/ggml-vulkan/cmake/shaderc/sources.json`](https://github.com/ggml-org/llama.cpp/blob/v1.2.0/ggml/src/ggml-vulkan/cmake/shaderc/sources.json) from Nix so it can fetch the correct archives that way. It can get away with this because the Nix file is in the same tree as the JSON one. Trying to read `sources.json` out of `src` here would require (the equivalent of) import-from-derivation, which is off-limits in Nixpkgs.

Option 1 would be to vendor a copy of `sources.json` here. I'm not thrilled about duplicating that information, but it's just a short list of URL/hash pairs, so it shouldn't be too bad. We'd probably want to compare the vendored copy against the one in `src` at build-time, and throw an error early if it doesn't match. (One note: The hashes are in hex rather than SRI format. Don't know if that will be an issue as `sha256 = "…";` gets deprecated in favor of `hash = "…";`.)

Option 2 would be to do something similar to `npmDeps`: make a fixed-output derivation that can read `sources.json` from `src` and fetch/unpack the archives. This would avoid vendoring anything, and should simplify the changes to the update script: we could probably just add `--custom-dep shadercSources` to the `nix-update` command. But then it's doing its own `curl`s instead of using `fetchurl`, and probably won't pass all the same options - don't know if that's an issue or not. Might be overkill, too.

Any thoughts on which way to go if I make a PR for this? Or any other approaches I might have missed?

### System metadata

Main machine where I first discovered this (unsupported):
 - system: `"x86_64-darwin"`
 - host os: `Darwin 24.6.0, macOS 15.8.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.34.9`
 - channels(root): `"nixpkgs-26.05-darwin"`
 - nixpkgs: `/nix/store/vk8c1na8xqsvihw0vrc4ji2zzrcm12rv-nixpkgs-26.05-darwin/nixpkgs`

Linux VM (`darwin.linux-builder`) where I confirmed it still happens on supported systems:
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.47, NixOS, 25.11 (Xantusia), 25.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/rpkm9j64qn0h6fcbfliaka183bi45abn-source`

### Notify maintainers

CC `llama-cpp` maintainers: @booxter @philiptaron @recutita @xddxdd @yuannan @ConnorBaker @GaetanLepage @SomeoneSerge @YorikSar @samuela @81reap @ethancedwards8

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
GitHub: https://github.com/NixOS/nixpkgs/issues/607336
