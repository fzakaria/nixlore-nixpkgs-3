From: "groodt" <groodt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: 0.22.0 -> 0.24.0
Date: Sat, 30 Mar 2019 21:06:51 +0000
Message-ID: <58147.c478289416@nixpkgs.nixlore.dev>
In-Reply-To: <58147@nixpkgs.nixlore.dev>
References: <58147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58147#issuecomment-478289416
X-GitHub-Login: groodt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Darwin success: https://github.com/NixOS/nixpkgs/pull/58147/checks?check_run_id=88814348
> 
> Was the sandbox disabled?

@uri-canva I imagine it must have been disabled by @LnL7 or somebody else.

In summary @uri-canva all of our struggling with Darwin specific sandbox issues was unnecessary. Still valuable information, but ultimately unnecessary. It should have been possible to merge 0.23.0 or 0.23.2 once we had them building locally on Mac and remotely with Ofborg for Linux.

Main important things I've learned:
1. Hydra and Ofborg are different. Running on different hardware for different purposes.
2. On Hydra, `sandbox` is not enabled for Darwin builds. Precisely because of issues like we've encountered. `sandbox` simply isn't ready yet for Darwin.
3. Ofborg builds can have `sandbox` enabled or disabled for Darwin, so it can be flaky. I think it's not intended for Ofborg to block merges to master, but rather to give higher confidence and catch obvious issues. 
4. There is an issue with Ofborg build failure messages on Darwin. When it encounters a `sandbox` related issue like we have, it is manifesting as a timeout incorrectly.

@Profpatsch I've squashed all my commits into 1 now and removed all TODOs. So the PR is ready for review.

Ironically, it is now the linux build failing. It builds Bazel and gets all the way to the tests and then fails with:
```
ERROR: /build/_bazel_nixbld/96c321f6d4067432c019ff2725c18acb/external/bazel_tools/tools/jdk/BUILD:218:1: no such package '@remote_java_tools//': java.io.IOException: Error downloading [https://mirror.bazel.build/bazel_java_tools/java_tools_pkg-0.5.1.tar.gz] to /build/_bazel_nixbld/96c321f6d4067432c019ff2725c18acb/external/remote_java_tools/java_tools_pkg-0.5.1.tar.gz: Unknown host: mirror.bazel.build and referenced by '@bazel_tools//tools/jdk:JacocoCoverageRunner'
ERROR: Analysis of target '//examples/cpp:hello-success_test' failed; build aborted: no such package '@remote_java_tools//': java.io.IOException: Error downloading [https://mirror.bazel.build/bazel_java_tools/java_tools_pkg-0.5.1.tar.gz] to /build/_bazel_nixbld/96c321f6d4067432c019ff2725c18acb/external/remote_java_tools/java_tools_pkg-0.5.1.tar.gz: Unknown host: mirror.bazel.build
```
