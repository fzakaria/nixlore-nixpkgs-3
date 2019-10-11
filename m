From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bazel: 0.29.0 -> 1.0.0
Date: Fri, 11 Oct 2019 12:17:07 +0000
Message-ID: <69252.c541040021@nixpkgs.nixlore.dev>
In-Reply-To: <69252@nixpkgs.nixlore.dev>
References: <69252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69252#issuecomment-541040021
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/bazelbuild/bazel/commit/ada2c55dcc106cd55bafbbe5d9a966e21e4770e0 introduced explicit `--sdk macosx` parameters, and our `sed` to patch this to `${stdenv.cc}/bin/clang` didn't apply anymore.

I pushed a commit on top of it which should fix the two currently not matching occurences in `src/tools/xcode/realpath/BUILD` and `tools/osx/BUILD`, but I'm not sure if more work is needed.

I'm not sure why we need this in first place - passing another compiler to use instead of xcrun should be something supported upstreamed somehow by `BAZEL_USE_CPP_ONLY_TOOLCHAIN`, so this might be an upstream bug while building bazel itself.
