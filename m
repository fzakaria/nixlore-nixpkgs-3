From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Always cross compile
Date: Thu, 15 Mar 2018 14:52:31 +0000
Message-ID: <21471.c373403372@nixpkgs.nixlore.dev>
In-Reply-To: <21471@nixpkgs.nixlore.dev>
References: <21471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21471#issuecomment-373403372
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `crossSystem` vs `hostPlatform` things are actually all taken care of, now! What's left is:

 - [ ] #36867 LLVM-based cross compilation
 - [ ] Change `configureFlags` on `binutils` and `gcc` to be `[ "host" "build" "target" ]`. Watch out for this arm (`armv5` I think it is?) case where then things fail to build. Also do for `ghc` and any other compiler where we have `configureFlags` set today. Also make the various cases of `targetPrefix` unconditionally `hostPlatform.config "-"`. (Must be done with the previous.
