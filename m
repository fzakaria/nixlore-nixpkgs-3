From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bazel fails to execute in a project containing a .bazelversion file
Date: Tue, 28 Nov 2023 09:56:47 +0000
Message-ID: <80950.c1829473680@nixpkgs.nixlore.dev>
In-Reply-To: <80950@nixpkgs.nixlore.dev>
References: <80950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80950#issuecomment-1829473680
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to work fine at least for `bazel_6` and `bazel_5` now:
```console
$ cat .bazelversion 
6.2.0
$ nix run nixpkgs#bazel_6 -- version
Starting local Bazel server and connecting to it...
Build label: 6.2.0- (@non-git)
Build target: bazel-out/k8-opt/bin/src/main/java/com/google/devtools/build/lib/bazel/BazelServer_deploy.jar
Build time: Tue Jan 1 00:00:00 1980 (315532800)
Build timestamp: 315532800
Build timestamp as int: 315532800
$ nix run nixpkgs#bazel_5 -- version
ERROR: The project you're trying to build requires Bazel 6.2.0 (specified in /home/claudio/source/rules_haskell/.bazelversion), but it wasn't found in /nix/store/77y5mfzf6zp39zg9byz7vxw8nrv6rn50-bazel-5.4.1/bin.

Bazel binaries for all official releases can be downloaded from here:
  https://github.com/bazelbuild/bazel/releases

Please put the downloaded Bazel binary into this location:
  /nix/store/77y5mfzf6zp39zg9byz7vxw8nrv6rn50-bazel-5.4.1/bin/bazel-6.2.0-linux-x86_64
$ echo 5.4.1 > .bazelversion 
$ nix run nixpkgs#bazel_5 -- version
WARNING: Running Bazel server needs to be killed, because the startup options are different.
Starting local Bazel server and connecting to it...
Build label: 5.4.1- (@non-git)
Build target: bazel-out/k8-opt/bin/src/main/java/com/google/devtools/build/lib/bazel/BazelServer_deploy.jar
Build time: Tue Jan 1 00:00:00 1980 (315532800)
Build timestamp: 315532800
Build timestamp as int: 315532800
```
