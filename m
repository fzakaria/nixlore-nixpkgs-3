From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerabilities in ghostscript and imagemagick
Date: Wed, 22 Aug 2018 10:14:37 +0000
Message-ID: <45458.c414983666@nixpkgs.nixlore.dev>
In-Reply-To: <45458@nixpkgs.nixlore.dev>
References: <45458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45458#issuecomment-414983666
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>According to this article, [VU#332928](https://www.kb.cert.org/vuls/id/332928),
>ghostscript contains multiple -dSAFER sandbox bypass vulnerabilities.
>This allows an attacker to access the local files from a manipulated PDF/PS file.

I have a suspicion, that the same problem might be present in, among others:

GIMP
Zathura
some CUPS filters
Evince

While ImageMagick is more likely to be used server-side, some isolation measures when using Postscript-related packages on the client side might also be useful.
