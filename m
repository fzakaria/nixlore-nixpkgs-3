From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: fix darwin build on hydra
Date: Sun, 29 Jul 2018 02:30:57 +0000
Message-ID: <44181.c408647513@nixpkgs.nixlore.dev>
In-Reply-To: <44181@nixpkgs.nixlore.dev>
References: <44181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44181#issuecomment-408647513
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The xcode_locator is still an issue though, right? The Hydra machines definitely don't have Xcode installed.

There are two xcode_locator related issues: one is that it's built during bootstrapping by hardcoding the compilation command:
https://github.com/bazelbuild/bazel/blob/696442c2cf3ab935b328000b78cac210300a7004/scripts/bootstrap/compile.sh#L317
This is fixed by this:
https://github.com/NixOS/nixpkgs/pull/44181/files#diff-4746b81564a01e241a84d455575437e7R80
The second issue is that it gets run to look for Xcode:
https://github.com/bazelbuild/bazel/blob/696442c2cf3ab935b328000b78cac210300a7004/tools/cpp/osx_cc_configure.bzl#L67
When that fails, it will fall back to the same logic Bazel uses on Linux:
https://github.com/bazelbuild/bazel/blob/696442c2cf3ab935b328000b78cac210300a7004/tools/cpp/osx_cc_configure.bzl#L160
So when building with Nix either on hydra or without Xcode installed it should all be ok.
