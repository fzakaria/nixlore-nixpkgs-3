From: "NejcZupec" <NejcZupec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: phantomjs2 does not build on darwin
Date: Fri, 27 Jan 2017 14:24:43 +0000
Message-ID: <22172.c275676439@nixpkgs.nixlore.dev>
In-Reply-To: <22172@nixpkgs.nixlore.dev>
References: <22172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22172#issuecomment-275676439
X-GitHub-Login: NejcZupec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to revert this commit (https://github.com/NixOS/nixpkgs/commit/5d6da38d33) and I still couldn't build phantomjs. I got the following error:

```
/nix/store/b2dgmram5q8ywz2gxvwsxizsffxynmhr-bash-4.4-p5/bin/bash: line 1:  3503 Trace/BPT trap: 5       ./genstrings > sample.c
make[1]: *** [Makefile:244: genstrings] Error 133
make: *** [Makefile:40: all] Error 1
builder for '/nix/store/v08zwx9yjim1ypw94jc9iad6rqq8r243-cups-2.1.4.drv' failed with exit code 2
cannot build derivation '/nix/store/np92hn4k2narg05ckrk48ypfn7dzml83-phantomjs-2.1.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/np92hn4k2narg05ckrk48ypfn7dzml83-phantomjs-2.1.1.drv' failed
```
