From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbsd: update darwin patch
Date: Thu, 15 Feb 2018 16:48:22 +0000
Message-ID: <34990.c365988580@nixpkgs.nixlore.dev>
In-Reply-To: <34990@nixpkgs.nixlore.dev>
References: <34990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34990#issuecomment-365988580
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

````
In file included from arc4random.c:31:
../include/bsd/stdlib.h:70:66: error: token is not a valid binary operator in a preprocessor subexpression
#if defined(_GNU_SOURCE) && defined(__GLIBC__) && !__GLIBC_PREREQ(2, 26)
                                                  ~~~~~~~~~~~~~~~^
````
I think that needs to be split into two `#if`s to avoid the parse error if `__GLIBC_PREREQ` is not defined.
