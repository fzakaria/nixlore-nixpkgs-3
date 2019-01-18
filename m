From: "robinp" <robinp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-specific overrides in bazel 0.21 broke java compilation
Date: Fri, 18 Jan 2019 23:27:29 +0000
Message-ID: <54289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54289
X-GitHub-Login: robinp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/commit/9e9fec640edab8b92e84b6dfd8ea01c585715cea sets the `default_java_toolchain` macro's default JVM settings to correspond to Java 8. But this breaks the toolchains defined, especially the embedded ones (which are Java 9) and are used to do host (tool) builds.

This practically broke compiling Kythe with Bazel for me. Removing override just works (what was the original problem why it was introduced?)

If we really want to use `--host_javabase="@local_jdk//:jdk` in order to avoid downloading the embedded jdk, the right way to configure it for Java 8 is to set  `--host_java_toolchain=@bazel_tools//tools/jdk:toolchain_hostjdk8` as well. See https://bazel.googlesource.com/bazel/+/master/tools/jdk/BUILD#221 - this just overrides the `jvm_opts` the proper way.

Note: In [this branch](https://github.com/TreeTide/nixpkgs/commit/3edcd17aa9c23ebc49928a80402897e88fb1954f) removed the `jvm_opts` override and the `javabase` settings from `bazel/default.nix` locally and bazel built and tested fine for me (should I get a warning about the embedded jdk download?). I did'nt try adding both options yet.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/54289
