From: "lambdax-x" <lambdax-x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Issue using pandoc and pdflatex
Date: Thu, 27 Apr 2017 15:15:07 +0000
Message-ID: <25224.c297745175@nixpkgs.nixlore.dev>
In-Reply-To: <25224@nixpkgs.nixlore.dev>
References: <25224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25224#issuecomment-297745175
X-GitHub-Login: lambdax-x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't experience the same error:
```
nix-build 
these derivations will be built:
  /nix/store/5ysglzzlvp4gzxhjr0ghw8gqj8r0gb79-test.drv
building path(s) ‘/nix/store/8m5d9hy753x6cifq9glx866i2620p8hb-test’
! LaTeX Error: File `lmodern.sty' not found.

Type X to quit or <RETURN> to proceed,
or enter new name. (Default extension: sty)

Enter file name: 
! Emergency stop.
<read *> 
         
l.3 \usepackage

pandoc: Error producing PDF
builder for ‘/nix/store/5ysglzzlvp4gzxhjr0ghw8gqj8r0gb79-test.drv’ failed with exit code 43
error: build of ‘/nix/store/5ysglzzlvp4gzxhjr0ghw8gqj8r0gb79-test.drv’ failed
```
but I guess scheme-basic does not contain everything pandoc needs. Using `texlive.combined.scheme-small` worked for me.
