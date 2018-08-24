From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: move darwin ad hoc code to darwin patch
Date: Fri, 24 Aug 2018 08:51:44 +0000
Message-ID: <45512.c415696412@nixpkgs.nixlore.dev>
In-Reply-To: <45512@nixpkgs.nixlore.dev>
References: <45512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45512#issuecomment-415696412
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I added it to the general configuration because it's not a workaround for some Darwin specific issue, but rather a way to pass the cc configuration that Nix prepares to Bazel. If we don't do that explicitly, Bazel will clear the environment when invoking the toolchain, and the configuration will be lost. The reason it worked on Linux and not Darwin is that only Darwin required building native code at that time.

I'd like it to remain in the general configuration for two reasons:
1. If native code is required to build Bazel on Linux, it can use the same patch. If we find a better way of doing it on Linux, chances are it will work on Darwin as well.
2. If Bazel is changed in a way that the patch breaks the build, people are more likely to notice and fix it if it's part of the general configuration, rather than the Darwin specific one.
