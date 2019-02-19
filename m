From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: set BAZEL_USE_CPP_ONLY_TOOLCHAIN=1 on Darwin
Date: Tue, 19 Feb 2019 01:03:35 +0000
Message-ID: <55582.c464937595@nixpkgs.nixlore.dev>
In-Reply-To: <55582@nixpkgs.nixlore.dev>
References: <55582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55582#issuecomment-464937595
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not documented as far as I know, but you can see what it does in the source: https://github.com/bazelbuild/bazel/blob/71bc38fe2d165fe523b19d7879096d3fdd2086fc/tools/cpp/cc_configure.bzl#L54.

It switches between macOS specific and unix generic detection of the CPP toolchain.

I'm against setting this in the Bazel wrapper though: if someone installs Bazel via nix in a profile, it should be possible to use it outside of nix, with the Xcode or CLT toolchains.

I'd prefer having this set in `buildBazelPackage`.
