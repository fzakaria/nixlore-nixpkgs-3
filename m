From: "aherrmann" <aherrmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: 0.28.1 -> 0.29.0
Date: Tue, 03 Sep 2019 08:54:42 +0000
Message-ID: <67835.c527368733@nixpkgs.nixlore.dev>
In-Reply-To: <67835@nixpkgs.nixlore.dev>
References: <67835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67835#issuecomment-527368733
X-GitHub-Login: aherrmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be orthogonal to https://github.com/NixOS/nixpkgs/pull/66723, indeed. I've run the shebang tests from that branch on this PR and they passed, so there are no new unpatched shebangs.

> considering that I can observe the same issue with bazel 0.28.1 from nixpkgs master

That's odd, https://github.com/NixOS/nixpkgs/pull/66718 solved the similar issue for me with bazel 0.28.1. I see how https://github.com/NixOS/nixpkgs/commit/c4813515ca34e7f2aef73280646c94c4c1b0eb86 is related. But, it seems that another change in Bazel 0.29 triggers this issue in combination with https://github.com/NixOS/nixpkgs/commit/c4813515ca34e7f2aef73280646c94c4c1b0eb86.

> My understanding is that bazel in nixpkgs is not correctly passing the PATH environment variable to the python script runner. For now I'm fixing it by manually injecting PATH: tweag/rules_haskell@0882c7c

Looking at the `//tests/version-macros` failure, the Python stub template is instantiated with `%python_binary% = "python"`. Bazel has [some logic](https://github.com/bazelbuild/bazel/blob/bb26694806c9a9c2b3f39100ddd4b00e0d8285cd/src/main/java/com/google/devtools/build/lib/bazel/rules/python/BazelPythonSemantics.java#L403-L425) to calculate that value based on the Bazel configuration. Maybe nixpkgs should adjust the default config to produce a more sensible value for `%python_binary%` in the context of nixpkgs. If it was an absolute path, then Bazel [wouldn't consult `PATH`](https://github.com/bazelbuild/bazel/blob/bb26694806c9a9c2b3f39100ddd4b00e0d8285cd/src/main/java/com/google/devtools/build/lib/bazel/rules/python/python_stub_template.txt#L63-L65).

Alternatively, did you try extending the `defaultShellPath` in `bazel/default.nix` to include the Python interpreter? Bazel seems to assume that `python` is in `PATH`. So, maybe that's another solution to the problem. However, I'm not sure how that plays with Python 2 vs. 3.

Working around the issue downstream in rules sets by extending `PATH` does not seem like a good solution. Most rules sets are not written with nixpkgs in mind.
