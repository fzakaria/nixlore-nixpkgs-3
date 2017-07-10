From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell -p qt5.qtbase drops files into my current directory
Date: Mon, 10 Jul 2017 19:16:18 +0000
Message-ID: <27174.c314206623@nixpkgs.nixlore.dev>
In-Reply-To: <27174@nixpkgs.nixlore.dev>
References: <27174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27174#issuecomment-314206623
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel  you was approved this (current) approach in #20856 and specifically, because ``$PWD/__nix__qt5__`` replace random paths with more predictabe (/tmp/$derivation path is always same now)

>>   What you think about make these temporary location a derivation (one per packages set)?
>
> @avnik That would be great, but I do not know a way to create a derivation inside a builder.

Not in builder, but in expression (I put example in one of comments above)
