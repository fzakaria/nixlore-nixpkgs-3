From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: fix darwin
Date: Tue, 26 Jun 2018 16:43:24 +0000
Message-ID: <42609.c400383797@nixpkgs.nixlore.dev>
In-Reply-To: <42609@nixpkgs.nixlore.dev>
References: <42609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42609#issuecomment-400383797
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it's only needed here though:

https://github.com/bazelbuild/bazel/blob/dfa8dcde7388d0f57c2e2f21d96f388a566a4fb6/src/main/java/com/google/devtools/build/lib/exec/apple/XcodeLocalEnvProvider.java#L94

conditional on the environment having an Xcode version override. Following the thread of that data through the code, I think it's originally set here:

https://github.com/bazelbuild/bazel/blob/b0440164eda858fa0e14f623780a00b30e20ebf7/src/main/java/com/google/devtools/build/lib/rules/apple/AppleCommandLineOptions.java#L76

so it's only necessary if you specify an Xcode version other than the currently selected default, and Bazel has to find where that Xcode is, so it runs the `xcode-locator` tool.

So it's needed to run Bazel correctly in the general case, but it's not needed to run Bazel inside Nix, either during its own build and install phase or when used to build other derivations.
