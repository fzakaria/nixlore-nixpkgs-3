From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Get rid of builderDefsPackage
Date: Mon, 22 Sep 2014 17:27:12 +0000
Message-ID: <4210.c56408328@nixpkgs.nixlore.dev>
In-Reply-To: <4210@nixpkgs.nixlore.dev>
References: <4210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4210#issuecomment-56408328
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We have too many ways to write packages, let's get rid of ways we all agree they're deprecated. Any reason to keep builderDefsPackage?
> 
> ```
> $ git grep ^builderDefsPackage|wc -l
> 93
> ```

None as nobody wants to get rid of the drawbacks of our stdenv (adding 
new compressor support to unpackPhase still causes mass rebuild etc), 
but escaping is even worse in the recommended way; so I cannot write
anything readable that would correctly set non-trivial configureFlags
without builderDefs for xscreensaver…
