From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bzip2 package doesn't produce libbz2.dylib on darwin
Date: Wed, 03 Feb 2016 10:41:48 +0000
Message-ID: <6504.c179158867@nixpkgs.nixlore.dev>
In-Reply-To: <6504@nixpkgs.nixlore.dev>
References: <6504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6504#issuecomment-179158867
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's because bzip2 doesn't use autoconf/automake but has it's custom makefiles (which only knows to build dynamic libs on ELF systems).

It'd be nice to get this fixed since bzip2 is currently blocking the multiple-outputs branch on Darwin (https://github.com/NixOS/nixpkgs/commit/5df65579ce44a30addf8bc3812b959d198bf4fcd for discussion). What'd need to be done is to patch `Makefile-libbz2_so` in the bzip2 source tree (https://gist.github.com/dezgeg/444ae4e59f04ec04574f) to work on Darwin.
