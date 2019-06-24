From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bazel can't find ar
Date: Mon, 24 Jun 2019 21:30:59 +0000
Message-ID: <38471.c505189722@nixpkgs.nixlore.dev>
In-Reply-To: <38471@nixpkgs.nixlore.dev>
References: <38471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38471#issuecomment-505189722
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pretty sure I found the root cause of this problem! Turns out bazel provides [default locations to standard tools](https://github.com/bazelbuild/bazel/blob/08d2c3d63770eadf54443e69f43d44c4f2551d46/tools/cpp/cc_toolchain_config.bzl#L1311) that some bazel rules use. The file I linked is actually auto-generated, which made debugging very confusing. I initially patched that file, without noticing that the build process would just override it with the old one. No idea why they check in the generated file.

Anyway, the tool location is ultimately determined by [this function](https://github.com/bazelbuild/bazel/blob/08d2c3d63770eadf54443e69f43d44c4f2551d46/tools/cpp/unix_cc_configure.bzl#L76) which just uses `which` to discover the tool locations. So all that is needed is to add `bintools` to the `buildInputs` of `bazel`.

I'll solve this as part of https://github.com/NixOS/nixpkgs/pull/63616.
