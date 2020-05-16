From: "Wulfsta" <Wulfsta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Problem with deps in build-bazel-package
Date: Sat, 16 May 2020 02:45:19 +0000
Message-ID: <87922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87922
X-GitHub-Login: Wulfsta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Description**
While trying to [package](https://github.com/Wulfsta/nixos-rocm/tree/tensorflow-source) TensorFlow 2.2.0 for ROCm I observed an issue that I think might be related to the way `build-bazel-package` works. It appears that when fetching sources for a Bazel build, `bazel fetch` [is run](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/build-bazel-package/default.nix#L82). I am seeing the following behavior:
```
...
ERROR: /build/output/external/mkl_dnn/BUILD.bazel:53:1: no such package '@mkl_dnn//third_party/mkl_dnn': BUILD file not found in directory 'third_party/mkl_dnn' of external repository @mkl_dnn. Add a BUILD file to a directory to mark it as a package. and referenced by '@mkl_dnn//:mkl_dnn'
...
ERROR: /build/output/external/mkl_dnn/BUILD.bazel:53:1: no such package '@mkl_dnn//third_party/mkl_dnn': BUILD file not found in directory 'third_party/mkl_dnn' of external repository @mkl_dnn. Add a BUILD file to a directory to mark it as a package. and referenced by '@mkl_dnn//:mkl_dnn'
...
ERROR: /build/output/external/mkl_dnn/BUILD.bazel:53:1: no such package '@mkl_dnn//third_party/mkl_dnn': BUILD file not found in directory 'third_party/mkl_dnn' of external repository @mkl_dnn. Add a BUILD file to a directory to mark it as a package. and referenced by '@mkl_dnn//:mkl_dnn'
...
```
and am not the first to observe this error, as seen in [this issue](https://github.com/NixOS/nixpkgs/issues/77771#issuecomment-590032366).

My assumption (possibly a poor one) is that `bazel fetch` is fetching all dependencies for TensorFlow even if those dependencies are not needed for the given build parameters (or something in both my own and @mjlbach's derivations is/was wrong). I assume that the build system is smarter than this, and that a standard `bazel build` does not do the same thing, [downloading only what it needs](https://docs.bazel.build/versions/master/external.html#fetching-dependencies) given the build flags. Following that thought would the behavior change if `deps` was switched to use `bazel build --build=false <flags>` instead of `bazel fetch`? If this did in fact only download what was needed for the build, packages would likely need to be changed to add switch statements for each combination of optional inputs to select a correct sha256.

I have not attempted to pursue this change myself, as I:
1. am not familiar enough with Bazel to really know why this error is happening
2. am not sure if any of my assumptions about the build system are correct
3. thought asking here first would be a better option than spending time on a possibly wrong solution

**To Reproduce**
Steps to reproduce the behavior:
1. Attempt to bump the version of TensorFlow to 2.2.0 using `bazel` as packaged in `nixpkgs` to meet the minimum Bazel version needed.

**Expected behavior**
Correctly resolve the Bazel `deps` derivation.

**Notify**
@mboes
@uri-canva
@timokau
@abbradar
@kalbasit
@matthewbauer
@andrew-d
@mjlbach
@flokli
@andir
@acowley

**Metadata**
Result of `nix-shell -p nix-info --run "nix-info -m"`:
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.39, NixOS, 20.09pre225264.683c68232e9 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(root): `"nixos-20.09pre225264.683c68232e9"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/87922
