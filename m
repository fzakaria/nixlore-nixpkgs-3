From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bazel: 0.29.0 -> 1.0.0
Date: Thu, 10 Oct 2019 21:07:18 +0000
Message-ID: <69252.c540796717@nixpkgs.nixlore.dev>
In-Reply-To: <69252@nixpkgs.nixlore.dev>
References: <69252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69252#issuecomment-540796717
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We’ll have to fix the darwin build now:
> 
> ```
> Building Bazel from scratch....../usr/bin/xcrun --sdk macosx clang -fobjc-arc -framework CoreServices -framework Foundation -o /private/tmp/nix-build-bazel-1.0.0.drv-0/bazel_s6Mj2C4u/archive/_embedded_binaries/xcode-locator tools/osx/xcode_locator.m
> xcode-select: error: no developer tools were found at '/Applications/Xcode.app', and no install could be requested (perhaps no UI is present), please install manually from 'developer.apple.com'.
> ./bazel_src/scripts/generate_bash_completion.sh: line 71: ./bazel_src/output/bazel: No such file or directory
> builder for '/nix/store/lfpcg31ckz5xf8bdygimz41ngc2dfh0h-bazel-1.0.0.drv' failed with exit code 127
> ```
> 
> @kalbasit, @uri-canva any input?

Maybe we should fix/expand this :point_down:?

https://github.com/NixOS/nixpkgs/blob/73eb01bde000c34b54764f6f2b9fd1d89a54ccfa/pkgs/development/tools/build-managers/bazel/default.nix#L309-L313
