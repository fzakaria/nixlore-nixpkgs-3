From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autofs: do not strip needed symbols
Date: Thu, 09 Nov 2017 03:12:52 +0000
Message-ID: <31038.c343034739@nixpkgs.nixlore.dev>
In-Reply-To: <31038@nixpkgs.nixlore.dev>
References: <31038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31038#issuecomment-343034739
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Makefile contains this snippet:
```make
ifdef DONTSTRIP
STRIP     ?= :
else
STRIP     ?= strip --strip-debug
endif
```
and then invokes something like `$(STRIP) some.o`. It clearly expects that if the user exports STRIP, he should know better how to strip autofs.
