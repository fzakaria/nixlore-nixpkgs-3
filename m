From: "thblt" <thblt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tex from tetex segfaults
Date: Sat, 02 Dec 2017 21:09:00 +0000
Message-ID: <32264.c348720286@nixpkgs.nixlore.dev>
In-Reply-To: <32264@nixpkgs.nixlore.dev>
References: <32264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32264#issuecomment-348720286
X-GitHub-Login: thblt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@orivej You're right, but building auctex depends on tetex somehow.  I hit the problem when trying to build `release_11_91`:

```
$ nix-shell --pure -p gnumake   texlive.combined.scheme-full --run make                                                          (cd latex ; make all)                                                                                                                                                                      
make[1]: Entering directory '/home/thblt/.emacs.d/lib/auctex/latex'                                                                                                                        
/nix/store/kgnahyg1jp2230n93cqzh2l7ykwgxnmw-tetex-3.0/bin/tex '\nonstopmode \input bootstrap.ins'
This is TeX, Version 3.141592 (Web2C 7.5.4)                                                                                                                                                
make[1]: *** [Makefile:74: preview-mk.ins] Segmentation fault                                                                                                                              
make[1]: Leaving directory '/home/thblt/.emacs.d/lib/auctex/latex'
make: *** [Makefile:214: texmf] Error 2
```
