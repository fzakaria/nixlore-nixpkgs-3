From: "aherrmann" <aherrmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bazel fails to execute in a project containing a .bazelversion file
Date: Mon, 24 Feb 2020 11:37:10 +0000
Message-ID: <80950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80950
X-GitHub-Login: aherrmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Bazel fails to execute in a project containing a `.bazelversion` file. Tools like [bazelisk](https://github.com/bazelbuild/bazelisk) or [Bazel's own wrapper script](https://github.com/bazelbuild/bazel/blob/df329ce6a11ff0dd0888722220c4f7f5d0d288c2/scripts/packages/bazel.sh) use this file to determine which Bazel version to use in a project.

**To Reproduce**
Execute the following steps:
```
$ touch WORKSPACE
$ echo 2.0.0 >.bazelversion
$ nix run -f channel:nixpkgs-unstable bazel -c bazel version
```
This should produce the following error message
```
ERROR: The project you're trying to build requires Bazel 2.0.0 (specified in .../.bazelversion), but it wasn't found in /nix/store/j2j42fq57shn9cr3ww9liz37dyj1f7mm-bazel-2.0.0/bin.

Bazel binaries for all official releases can be downloaded from here:
  https://github.com/bazelbuild/bazel/releases

Please put the downloaded Bazel binary into this location:
  /nix/store/j2j42fq57shn9cr3ww9liz37dyj1f7mm-bazel-2.0.0/bin/bazel-2.0.0-linux-x86_64
```

**Expected behavior**
Bazel should successfully print its version information, e.g.
```
Starting local Bazel server and connecting to it...
Build label: 2.0.0- (@non-git)
Build target: bazel-out/k8-opt/bin/src/main/java/com/google/devtools/build/lib/bazel/BazelServer_deploy.jar
Build time: Tue Jan 1 00:00:00 1980 (315532800)
Build timestamp: 315532800
Build timestamp as int: 315532800
```

**Additional context**
Bazel comes with a [wrapper script](https://github.com/bazelbuild/bazel/blob/df329ce6a11ff0dd0888722220c4f7f5d0d288c2/scripts/packages/bazel.sh) that can switch between multiple installed Bazel versions depending on the execution environment (`.bazelversion` or `$USE_BAZEL_VERSION`). Nixpkgs installs that wrapper script as the `bazel` binary, the actual Bazel binary is installed as `bazel-real`. See https://github.com/NixOS/nixpkgs/pull/49799 (cc @Profpatsch @andyscott @mboes).

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.3.0-40-generic, Ubuntu, 19.10 (Eoan Ermine)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.2`
 - channels(aj): `"nixpkgs-20.09pre214374.1fe82110feb"`
 - nixpkgs: `/home/aj/.nix-defexpr/channels/nixpkgs`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: bazel
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/80950
