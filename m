From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libreoffice tests segfault on x86_64
Date: Mon, 13 Jun 2016 13:54:52 +0000
Message-ID: <15825.c225587651@nixpkgs.nixlore.dev>
In-Reply-To: <15825@nixpkgs.nixlore.dev>
References: <15825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15825#issuecomment-225587651
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (soffice:5658): GdkPixbuf-WARNING *_: Cannot open pixbuf loader module file '/nix/store/r4s8cbv7kb1rx7jmr46yci08hxnjpr82-librsvg-2.40.9-dev/lib/gdk-pixbuf-2.0/_/loaders.cache': No such file or directory

Hmm, that seems clearly a multiple-output-related bug, as `loaders.cache` is in the `.out` and not `.dev` output of `librsvg`.
