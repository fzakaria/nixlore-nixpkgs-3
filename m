From: "matthew-piziak" <matthew-piziak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The state of Emacs
Date: Thu, 21 Feb 2019 23:38:25 +0000
Message-ID: <11503.c466213792@nixpkgs.nixlore.dev>
In-Reply-To: <11503@nixpkgs.nixlore.dev>
References: <11503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11503#issuecomment-466213792
X-GitHub-Login: matthew-piziak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I use a more recently Clang I get 
```
poppler-hack.cc: In function 'char* _xpoppler_goo_string_to_utf8(const GooString*)':
poppler-hack.cc:65:30: error: 'const class GooString' has no member named 'getCString'; did you mean 'GooString'?
       result = g_convert (s->getCString () + 2,
                              ^~~~~~~~~~
                              GooString
make[1]: *** [Makefile:565: epdfinfo-poppler-hack.o] Error 1
make[1]: Leaving directory '/tmp/nix-build-emacs-pdf-tools-server-0.80.drv-0/source/server'
make: *** [Makefile:366: all] Error 2
```
Which suggests the patch isn't taking, despite me seeing `applying patch /nix/store/mlv9a4nfaa6cpjdna8ggw8bnyyd3zykh-pdf-tools.patch`.
