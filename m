From: "robx" <robx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Provide middle-ground overlay between pkgsMusl and pkgsStatic
Date: Tue, 20 Sep 2022 18:31:21 +0000
Message-ID: <61575.c1252754775@nixpkgs.nixlore.dev>
In-Reply-To: <61575@nixpkgs.nixlore.dev>
References: <61575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61575#issuecomment-1252754775
X-GitHub-Login: robx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pkgsSharedStatic` would seem to be good to have to allow building static binaries against libraries like `libpq`, which seems quite hard to get to work in a purely static environment since its build system isn't prepared for that (compare https://github.com/NixOS/nixpkgs/issues/191920).

(Not sure how much of a special case `postgresql` is here -- patching the one package to work on `pkgsStatic` seems fine, but if it's a common problem it might indicate that a fully static package set is unlikely to ever build reliably...)
