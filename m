From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openblas: 0.3.4 -> 0.3.5, rework a bit
Date: Sun, 03 Feb 2019 02:40:31 +0000
Message-ID: <53972.c460017818@nixpkgs.nixlore.dev>
In-Reply-To: <53972@nixpkgs.nixlore.dev>
References: <53972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53972#issuecomment-460017818
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, two things I noticed:

1) While `builtins.toString true` is `"1"`, apparently `builtins.toString false` is `""`.  So the values that used to be "0" are now empty, which likely has a different meaning to openblas's build system.  Sorry, I really thought i checked that :/.

2) Why is fortran a buildPackages like HOSTCC? Is that correct? Whatever the right answer is, we may need to fix/change the prefix used to match its role.

3) I don't know if this is the trouble but FWIW this enables tests in the non-cross case (as usual), we were apparently previously disabling them unless it was cross... which got overridden to disabled by mkDerivation anyway >.<.

Very sorry re:1, although it's a shame because I like this much better.  But broken is worse than ugly! :P
