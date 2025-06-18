From: "swagtop" <swagtop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LLD linker does not have required nixpkgs wrapper script and flags
Date: Wed, 18 Jun 2025 14:06:59 +0000
Message-ID: <24744.c2984373098@nixpkgs.nixlore.dev>
In-Reply-To: <24744@nixpkgs.nixlore.dev>
References: <24744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24744#issuecomment-2984373098
X-GitHub-Login: swagtop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Related: do you know if this also applies to oxalica's rust overlay?

Can confirm that I've had this issue on oxalica's overlay. Using this rustflag solved it: `-Zlinker-features=-lld`. 

It seems I only need to use this flag when specifying a target, but it should be mentioned that on the host target I'm setting the dynamic library searchpath through `rpath` with rustflags, instead of using `LD_LIBRARY_PATH`.
