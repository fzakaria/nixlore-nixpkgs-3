From: "teburd" <teburd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Closure size of musl C++ programs bloated due to location of libstdc++
Date: Wed, 13 Jan 2021 15:43:43 +0000
Message-ID: <75476.c759533057@nixpkgs.nixlore.dev>
In-Reply-To: <75476@nixpkgs.nixlore.dev>
References: <75476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75476#issuecomment-759533057
X-GitHub-Login: teburd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've really dug into the issue of strip here and its clear that the problem is, I believe, that the host toolchains strip is being used for the cross compiled gcc, this is fine for the binaries but for the libraries which are for the target architecture we likely want to use to the cross-compiler toolchains binutils variant of strip to do the job. strip.sh and mkDerivation don't directly provide any method for doing this that I could find. A custom fixup hook could be written for gcc that does this exactly thing, given a list of host strip dirs and target strip dirs, along with the appropriate binaries.

Any thoughts on the above thinking? if so I'll write up an issue for it and try my hand at solving the issue.
