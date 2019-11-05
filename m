From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.tensorflow build is broken on master
Date: Tue, 05 Nov 2019 05:30:09 +0000
Message-ID: <71578.c549668848@nixpkgs.nixlore.dev>
In-Reply-To: <71578@nixpkgs.nixlore.dev>
References: <71578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71578#issuecomment-549668848
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer here's the output:

```
❯ nix-shell --show-trace -I nixpkgs=/Computer/nixpkgs -p 'python3.buildEnv.override { extraLibs = [ python3Packages.tensorflow ]; }'
error: while evaluating the attribute 'buildInputs' of the derivation 'shell' at /Computer/nixpkgs/pkgs/build-support/trivial-builders.nix:7:14:
while evaluating the attribute 'passAsFile' of the derivation 'python3-3.7.5-env' at /Computer/nixpkgs/pkgs/build-support/trivial-builders.nix:7:14:
while evaluating 'requiredPythonModules' at /Computer/nixpkgs/pkgs/top-level/python-packages.nix:64:27, called from /Computer/nixpkgs/pkgs/development/interpreters/python/wrapper.nix:15:13:
while evaluating 'unique' at /Computer/nixpkgs/lib/lists.nix:643:12, called from /Computer/nixpkgs/pkgs/top-level/python-packages.nix:66:6:
while evaluating 'unique' at /Computer/nixpkgs/lib/lists.nix:643:12, called from /Computer/nixpkgs/lib/lists.nix:649:17:
while evaluating anonymous function at /Computer/nixpkgs/lib/lists.nix:152:16, called from undefined position:
while evaluating the attribute 'outPath' at /Computer/nixpkgs/lib/customisation.nix:159:7:
while evaluating the attribute 'src' of the derivation 'python3.7-tensorflow-gpu-1.14.0' at /Computer/nixpkgs/pkgs/development/interpreters/python/mk-python-derivation.nix:102:3:
while evaluating the attribute 'deps' of the derivation 'tensorflow-gpu-1.14.0' at /Computer/nixpkgs/pkgs/build-support/build-bazel-package/default.nix:15:10:
while evaluating the attribute 'nativeBuildInputs' of the derivation 'tensorflow-gpu-1.14.0-deps' at /Computer/nixpkgs/pkgs/build-support/build-bazel-package/default.nix:18:5:
while evaluating 'getOutput' at /Computer/nixpkgs/lib/attrsets.nix:464:23, called from undefined position:
while evaluating anonymous function at /Computer/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:133:17, called from undefined position:
while evaluating the attribute 'bazel' at /home/tyler/.config/nixpkgs/overlays/bazel.nix:9:25:
while evaluating the attribute 'bazel' at /home/tyler/.config/nixpkgs/overlays/bazel.nix:9:25:
infinite recursion encountered, at /home/tyler/.config/nixpkgs/overlays/bazel.nix:9:25
```

Edit: if I add `buildBazelPackage` to the others that are inherited by overlay, a similar issue happens:

```
error: while evaluating the attribute 'buildInputs' of the derivation 'shell' at /Computer/nixpkgs/pkgs/build-support/trivial-builders.nix:7:14:
while evaluating the attribute 'passAsFile' of the derivation 'python3-3.7.5-env' at /Computer/nixpkgs/pkgs/build-support/trivial-builders.nix:7:14:
while evaluating 'requiredPythonModules' at /Computer/nixpkgs/pkgs/top-level/python-packages.nix:64:27, called from /Computer/nixpkgs/pkgs/development/interpreters/python/wrapper.nix:15:13:
while evaluating 'unique' at /Computer/nixpkgs/lib/lists.nix:643:12, called from /Computer/nixpkgs/pkgs/top-level/python-packages.nix:66:6:
while evaluating 'unique' at /Computer/nixpkgs/lib/lists.nix:643:12, called from /Computer/nixpkgs/lib/lists.nix:649:17:
while evaluating anonymous function at /Computer/nixpkgs/lib/lists.nix:152:16, called from undefined position:
while evaluating the attribute 'outPath' at /Computer/nixpkgs/lib/customisation.nix:159:7:
while evaluating 'assertValidity' at /Computer/nixpkgs/pkgs/stdenv/generic/check-meta.nix:247:20, called from /Computer/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:278:18:
while evaluating 'checkValidity' at /Computer/nixpkgs/pkgs/stdenv/generic/check-meta.nix:228:19, called from /Computer/nixpkgs/pkgs/stdenv/generic/check-meta.nix:248:18:
while evaluating anonymous function at /Computer/nixpkgs/pkgs/stdenv/generic/check-meta.nix:41:56, called from /Computer/nixpkgs/pkgs/stdenv/generic/check-meta.nix:231:13:
while evaluating 'hasLicense' at /Computer/nixpkgs/pkgs/stdenv/generic/check-meta.nix:35:16, called from /Computer/nixpkgs/pkgs/stdenv/generic/check-meta.nix:42:5:
while evaluating the attribute 'buildBazelPackage' at /home/tyler/.config/nixpkgs/overlays/bazel.nix:9:24:
while evaluating the attribute 'buildBazelPackage' at /home/tyler/.config/nixpkgs/overlays/bazel.nix:9:24:
infinite recursion encountered, at /home/tyler/.config/nixpkgs/overlays/bazel.nix:9:24
```
