From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin: racket broken since 6.10 introduced back in August
Date: Sun, 04 Feb 2018 23:05:15 +0000
Message-ID: <34576.c362948132@nixpkgs.nixlore.dev>
In-Reply-To: <34576@nixpkgs.nixlore.dev>
References: <34576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34576#issuecomment-362948132
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the actual build problem that got introduced a few versions back.

```
clang -o racketcgc main.o  libracket.a libmzgc.a ../rktio/librktio.a  -ldl -lm
ld: warning: could not create compact unwind for _ffi_call_unix64: does not use RBP or RSP based frame
Undefined symbols for architecture x86_64:
  "_CFLocaleCopyCurrent", referenced from:
      _rktio_system_language_country in librktio.a(rktio_convert.o)
  "_CFLocaleGetIdentifier", referenced from:
      _rktio_system_language_country in librktio.a(rktio_convert.o)
  "_CFRelease", referenced from:
      _rktio_system_language_country in librktio.a(rktio_convert.o)
      _rktio_recase_utf16 in librktio.a(rktio_convert.o)
      _rktio_strcoll_utf16 in librktio.a(rktio_convert.o)
  "_CFStringCompare", referenced from:
      _rktio_strcoll_utf16 in librktio.a(rktio_convert.o)
  "_CFStringCreateMutableCopy", referenced from:
      _rktio_recase_utf16 in librktio.a(rktio_convert.o)
  "_CFStringCreateWithBytes", referenced from:
      _rktio_recase_utf16 in librktio.a(rktio_convert.o)
      _rktio_strcoll_utf16 in librktio.a(rktio_convert.o)
  "_CFStringGetCString", referenced from:
      _rktio_system_language_country in librktio.a(rktio_convert.o)
  "_CFStringGetCharacters", referenced from:
      _rktio_recase_utf16 in librktio.a(rktio_convert.o)
  "_CFStringGetLength", referenced from:
      _rktio_system_language_country in librktio.a(rktio_convert.o)
      _rktio_recase_utf16 in librktio.a(rktio_convert.o)
  "_CFStringLowercase", referenced from:
      _rktio_recase_utf16 in librktio.a(rktio_convert.o)
  "_CFStringUppercase", referenced from:
      _rktio_recase_utf16 in librktio.a(rktio_convert.o)
ld: symbol(s) not found for architecture x86_64
clang-4.0: error: linker command failed with exit code 1 (use -v to see invocation)
```
