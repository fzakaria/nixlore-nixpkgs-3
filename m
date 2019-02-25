From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC panic on darwin when building the static library of packages that depend on packages that link with libc++
Date: Mon, 25 Feb 2019 00:25:53 +0000
Message-ID: <55848.c466834533@nixpkgs.nixlore.dev>
In-Reply-To: <55848@nixpkgs.nixlore.dev>
References: <55848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55848#issuecomment-466834533
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patch https://github.com/basvandijk/ghc/commit/b2b92dde16275339293cedaa94d6745e69e904dc adds limited support for linker scripts to GHC and fixes this issue.  Both ​[macos-ghc863-panic](https://github.com/basvandijk/macos-ghc863-panic), [bytestring-conversion](https://gitlab.com/twittner/bytestring-conversion/issues/2) and [opencv-extra](https://github.com/LumiGuide/haskell-opencv/issues/138) build successfully with this patch and fail to build without it.

So one way forward if to revert the revert of https://github.com/NixOS/nixpkgs/commit/72e1764199805ab6e602fa3762a4d95bfdf80cb8 and apply the patch to GHC.

We could also wait and see what the GHC devs think of this patch and see if we can merge it upstream.
