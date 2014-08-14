From: "errge" <errge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Keep libgcc_s.so.1 around in the glibc out dir
Date: Thu, 14 Aug 2014 00:56:04 +0000
Message-ID: <3548.c52131766@nixpkgs.nixlore.dev>
In-Reply-To: <3548@nixpkgs.nixlore.dev>
References: <3548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3548#issuecomment-52131766
X-GitHub-Login: errge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Friends, sorry for the silence, but today I wanted to come up with a better solution for this problem, one that uses a fresh libgcc as suggested by @edolstra.  Unfortunately while learning and debugging pkgs/stdenv/linux/default.nix I found 3 other bugs and the day went away with fixing those...

I already have some code that handles this issue with 1 more build stage in a correct way, but it's not clean enough yet to post here, so I will try to do that tomorrow.

The end result of the solution will be similar to @vcunat's suggestion, but instead of hacking around it will instead just have one more build stage.

Actually, this seems to be a good idea anyways, because currently the production glibc is compiled by an ancient compiler, the same ancient compiler that @edolstra doesn't want to use for libgcc_s.

Strictly speaking, the current patch is absolutely correct, because it uses the libgcc_s from the same ancient compiler that is used to compile the glibc that tries to dlopen the libgcc_s.

But again, I think we shouldn't have this (so I'll prepare the proper solution):

```
$ strings -a /nix/store/pdskwizjw8ar31hql2wjnnx6g0s6xc50-glibc-2.19/lib/libc.so.6  | grep GCC
GCC: (GNU) 4.5.1
```
