From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Create a Cross Compiler for a Bare Bones Freestanding Program (Bootloader/OS)
Date: Tue, 15 Aug 2017 19:02:52 +0000
Message-ID: <28160.c322558246@nixpkgs.nixlore.dev>
In-Reply-To: <28160@nixpkgs.nixlore.dev>
References: <28160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28160#issuecomment-322558246
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sorry by "thingy" I meant any of `buildPlatform` `hostPlatform` `targetPlatform` `localSystem` or `crossSystem`, as they all share the same structure. Indeed that would come from the parsing call in `elaborate`.

I can't predict what autoconf with gcc and binutils would do with that config---but evidently something interesting based on the build failures you ran into. Then again, it could be cross compilation will generally be broken until https://github.com/NixOS/nixpkgs/pull/26805 is merged.
