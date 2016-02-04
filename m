From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Get rid of builderDefsPackage
Date: Thu, 04 Feb 2016 16:09:28 +0000
Message-ID: <4210.c179920807@nixpkgs.nixlore.dev>
In-Reply-To: <4210@nixpkgs.nixlore.dev>
References: <4210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4210#issuecomment-179920807
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well, the way it's done currently is rather hacky. Upstream apparently maintains a list of scripts which gets into `${texlive.bin.core.out}/share/texmf-dist/scripts/texlive/scripts.lst`, so I just symlink those that are present, using their basenames.

Where you would put packages with manual additions to that list?

Currently, `repstopdf` is among things that make it impossible to 
compile my thesis using the new texlive (I don't need to be able to
compile it right now, but including eps into pdf may be needed by other
people, too).

I have not yet looked into the bibliography problem, apparently some
bibtex things have a version incompatible with the disser package. This
may be an upstream problem with disser, though.
