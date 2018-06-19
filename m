From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell generic-builder: Yet more cross fixes
Date: Tue, 19 Jun 2018 20:25:01 +0000
Message-ID: <42247.c398533374@nixpkgs.nixlore.dev>
In-Reply-To: <42247@nixpkgs.nixlore.dev>
References: <42247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42247#issuecomment-398533374
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> libiconv

This is very interesting, because today I discovered that after updating the channel I no longer can build even a trivial program that uses `text` on macOS (no cross-compiling involved):
```
Undefined symbols for architecture x86_64:
  "_iconv", referenced from:
      _hs_iconv in libHSbase-4.9.1.0.a(iconv.o)
     (maybe you meant: <...> )
  "_iconv_close", referenced from:
      _hs_iconv_close in libHSbase-4.9.1.0.a(iconv.o)
     (maybe you meant: _hs_iconv_close)
  "_iconv_open", referenced from:
      _hs_iconv_open in libHSbase-4.9.1.0.a(iconv.o)
     (maybe you meant: _hs_iconv_open)
  "_locale_charset", referenced from:
      _localeEncoding in libHSbase-4.9.1.0.a(PrelIOUtils.o)
ld: symbol(s) not found for architecture x86_64
```
