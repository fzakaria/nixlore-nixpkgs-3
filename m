From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [RFC] libssl abstraction, default to libressl instead of openssl
Date: Sun, 22 Nov 2015 19:02:50 +0000
Message-ID: <10468.c158789741@nixpkgs.nixlore.dev>
In-Reply-To: <10468@nixpkgs.nixlore.dev>
References: <10468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10468#issuecomment-158789741
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Void Linux sounds as a Linux distribution, though

Also see Gentoo's [overlay](https://github.com/gentoo/libressl/).

> How do we prevent package authors to link openssl instead of libssl when creating new packages ?

This seems impossible; `openssl` is what is in all the documentation etc., NixOS is not powerful enough to make everyone switch to using `libssl` instead.

Here's how I would allow libressl:
```
openssl-official = <current openssl>
openssl = if config.useLibressl or false then libressl else openssl-official;
```
`openssl` is a generic[1] term for both the official OpenSSL library and its forks, and `openssl-official` can be used for packages that don't work with libressl, like so:
```
mypkg = callPackage ../development/mypkg { openssl = openssl-official; };
```
[1] Generic terms are generic, not the first user owns them -- Kay Sievers
