From: "YoshiRulz" <YoshiRulz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openssl.bin depends on perl because of c_rehash
Date: Sat, 10 Sep 2022 11:17:17 +0000
Message-ID: <19965.c1242707773@nixpkgs.nixlore.dev>
In-Reply-To: <19965@nixpkgs.nixlore.dev>
References: <19965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19965#issuecomment-1242707773
X-GitHub-Login: YoshiRulz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From [this comment](https://bugs.archlinux.org/task/54887#comment194294) on Arch Linux bug #54887, which was tracking this same problem:
> We could probably just either
> - make Perl an optdepends "for the c_rehash script"
> - replace the c_rehash script with a tiny shell script that invokes `openssl rehash "$@"`
>
> The latter relies on the fact that openssl-rehash is an identical, modern built-in C implementation of c_rehash.pl

Arch now lists `perl` as an optional dependency for `openssl`. But I like the other suggestion better: just drop Perl. You don't lose any functionality and, unlike with Arch, you don't need to worry about breaking anyone's workflow.
