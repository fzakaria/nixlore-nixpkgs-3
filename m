From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: spidermonkey build problem
Date: Sat, 30 Nov 2013 07:16:19 +0000
Message-ID: <1279.c29547393@nixpkgs.nixlore.dev>
In-Reply-To: <1279@nixpkgs.nixlore.dev>
References: <1279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1279#issuecomment-29547393
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I think of it, thread support shouldn't hurt to even have by default for spidermonkey_185 (and it's usual in distros).

The reason here is this Makefile line:

```
$(SHARED_LIBRARY): EXTRA_DSO_LDOPTS += -Wl,-soname,$(notdir $(SHLIB_ABI_VER))
```

I didn't have a clue such magic was possible, but make doesn't see the -lpthread and -ldl libs for this purpose (presumably in `EXTRA_DSO_LDOPTS` at that time), so it stops on those deps. I can hack around this problem, but if you have some good solution, it would be welcome.

It seems that for other distros don't patch this, so their make "works better" in this case (BTW, make-4.\* has been released).
