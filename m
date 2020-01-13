From: "multun" <multun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnustep.base fails with undefined symbol: xmemdup
Date: Mon, 13 Jan 2020 17:48:59 +0000
Message-ID: <76927.c573786193@nixpkgs.nixlore.dev>
In-Reply-To: <76927@nixpkgs.nixlore.dev>
References: <76927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76927#issuecomment-573786193
X-GitHub-Login: multun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I found something: the error occurs because `ld` doesn't load the correct version of `libbfd`.
The following error message is actually from the dynamic linker (`ld.so`) trying to load the static linker (`ld`):

> /nix/store/5nxyf0yn836j0acm82cz3g50d4glk5df-binutils-2.31.1/bin/ld: symbol lookup error: /nix/store/5nxyf0yn836j0acm82cz3g50d4glk5df-binutils-2.31.1/bin/ld: undefined symbol: xmemdup

I used `LD_DEBUG=symbols` to trace what the linker did to find the symbol, and found out that `/nix/store/qdmq411j36459sfqjm691451pipzwv73-libbfd-2.31.1/lib/libbfd-2.31.1.so` doesn't have xmemdup, but `/nix/store/5nxyf0yn836j0acm82cz3g50d4glk5df-binutils-2.31.1/lib/libbfd-2.31.1.so` has. `ld` loads the one from the `libbfd` package because of LD_LIBRARY_PATH taking precedence over rpath.

@orivej @edolstra @matthewbauer do you think this analysis is correct? do you have a fix in mind?
