From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross Compiling Haskell to Windows
Date: Thu, 08 Mar 2018 23:28:08 +0000
Message-ID: <36200.c371660651@nixpkgs.nixlore.dev>
In-Reply-To: <36200@nixpkgs.nixlore.dev>
References: <36200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36200#issuecomment-371660651
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@angerman sorry to not be getting back sooner.

> And yes I do mac -> windows

Cool. @LnL7 and I were working on on mac -> linux things that may help insofar that they fix general infra issues. I'll be working on some ios stuff shortly for work, which may also help.

> But they are used to build the cross compilers... And hence I run into that assert.

But then they should come from a previous bootstrapping stage (some `.buildPackages`) such that the assert isn't hit. Those variables are per-stage.

> We might need some additional logic for cross compilation though

Yeah there's quite likely some low hanging fruit to make it work for both without adding some complexity. Just a matter of using the right idioms.

> I think I did.

I'm going to check this right now. **edit** https://github.com/input-output-hk/nix-hs-hello-windows/pull/2/files
