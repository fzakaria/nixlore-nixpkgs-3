From: "puffnfresh" <puffnfresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Inconistent Haskell Binaries
Date: Sun, 10 May 2015 18:41:54 +0000
Message-ID: <7792.c100679700@nixpkgs.nixlore.dev>
In-Reply-To: <7792@nixpkgs.nixlore.dev>
References: <7792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7792#issuecomment-100679700
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had this same problem yesterday, except text was broken because of a bad link to bytestring. I deleted all my references to GHC and built again, but got the exact same problem once again. I deleted the references and rebuilt with `--option build-use-substitutes false`, which took forever but I finally had a working install.

I have a feeling something on Hydra is weird. But yeah, the real solution is to fix GHC:

https://ghc.haskell.org/trac/ghc/ticket/4012
