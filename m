From: "shmish111" <shmish111@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fully static Haskell executables - overview issue
Date: Wed, 16 Oct 2019 09:59:45 +0000
Message-ID: <43795.c542626276@nixpkgs.nixlore.dev>
In-Reply-To: <43795@nixpkgs.nixlore.dev>
References: <43795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43795#issuecomment-542626276
X-GitHub-Login: shmish111
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I recently came up against an issue when trying to build a fully static binary (for deployment to AWS Lambda). My executable code was using template haskell and it seems that it's not possible to build a static binary in this case. This is due to the fact that you need to pass `optl=-static` but that GHC needs to build a dynamic library to evaluate the TH code at compile time. My workaround was to hand off the TH code to a library and create a very simple executable that was constructed from 1 file only:
```haskell
module Main where
import qualified Lib
main = Lib.main
```
I had heard rumours that it's possible to get GHC to compile code with TH without building this dynamic library but I couldn't manage it.
