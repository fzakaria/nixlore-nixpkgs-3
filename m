From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc update problem
Date: Thu, 03 Mar 2016 10:33:31 +0000
Message-ID: <13629.c191698506@nixpkgs.nixlore.dev>
In-Reply-To: <13629@nixpkgs.nixlore.dev>
References: <13629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13629#issuecomment-191698506
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aha, localized the problem:

```
$ cat ./result/pack/lib/libm.so
/* GNU ld script
*/
OUTPUT_FORMAT(elf64-x86-64)
GROUP ( /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-glibc-2.23/lib/libm.so.6  AS_NEEDED ( /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-glibc-2.23/lib/libmvec_nonshared.a /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-glibc-2.23/lib/libmvec.so.1 ) )
```
