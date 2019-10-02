From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bazel fails to build java-tutorial project
Date: Wed, 02 Oct 2019 03:23:28 +0000
Message-ID: <70219.c537318842@nixpkgs.nixlore.dev>
In-Reply-To: <70219@nixpkgs.nixlore.dev>
References: <70219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70219#issuecomment-537318842
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, hm ... I poked around a bit in `pkgs/development/tools/build-managers/bazel/java-test.nix` and figured out that this works:

```
$ nix-shell --pure -p git -p cacert -p bazel -p openjdk8 -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/568a19b24e1720d58b9bc5644b724faf042079ef.tar.gz

[nix-shell:~/git/bazel/examples/java-tutorial]$ bazel build --host_javabase='@local_jdk//:jdk' --java_toolchain='@bazel_tools//tools/jdk:toolchain_hostjdk8' --javabase='@local_jdk//:jdk' //:ProjectRunner
Extracting Bazel installation...
Starting local Bazel server and connecting to it...
INFO: Analyzed target //:ProjectRunner (17 packages loaded, 332 targets configured).
INFO: Found 1 target...
Target //:ProjectRunner up-to-date:
  bazel-bin/ProjectRunner.jar
  bazel-bin/ProjectRunner
INFO: Elapsed time: 17.140s, Critical Path: 7.09s
INFO: 5 processes: 3 linux-sandbox, 2 worker.
INFO: Build completed successfully, 9 total actions
```

I don't know enough about bazel and its integration w/ nixpkgs to say whether I should *have* to do that though.
