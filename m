From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ion3: groff -> mandoc & fix build
Date: Mon, 19 Sep 2016 20:18:48 +0000
Message-ID: <18746.c248112614@nixpkgs.nixlore.dev>
In-Reply-To: <18746@nixpkgs.nixlore.dev>
References: <18746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18746#issuecomment-248112614
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LnL7 mandoc is a light, man compiler and a man pager. It originates from the OpneBSD world and been used in Void and Alpine for a few years now.

It's more useful and efficient to compare the two "stacks":

The Man-db stack:
- Man-db: Man & mdoc pager with apropos database using Berkeley database.
- Groff: .roff to man\mdoc\pdf\html conversion. The pdf output is broken without ghostscript. The html output is broken without netpbm.
- Closure: Around 80mb not including glibc. Over 200mb when pulling for pdfs and html support.

The Mandoc stack:
- Mandoc: man & mdoc pager without apropos but with all the roff functionality necessary to do standalone man, mdoc, html and some pdf output. There's also a built-in apropos but it currently depends on mariadb so I didn't package it with that. Upstream already committed the patches for a standalone database in trunk.
- Closure: 1.3MB not including glibc. Might get to 2MB with the standalone apropos release.

So, while the real goal \ challenge is to use mandoc in the base system for Nix's man page creation, it's a fairly hard sell when no other package can demonstrate just how trivial the process can be. So, I'm starting off with a few unrelated packages to ease people into it.

Eventually, upstream will release the standalone apropos as well and that's when we'll drop man-db & groff altogether. But it will take months for that to happen so I'm focusing on getting as much as possible now even if it's just small packages that aren't really part of the base system. Again, to put a few test cases for people to feel comfortable.

Besides, it also lightens up the hydra recompilation loads: groff recompile more often then mandoc because of all it's dependencies which leads to all the other packages that depend on it going through recompilation...

Personally, I only learned about this issue when I addressed some issues with man-db and groff that lead to mass rebuilds and having to recompile systemd just to get groff to compile... I'm not expert in all of this so going at it package by package through normal reviewing (which in this case means running _man foobar_) is really the right thing to do I think.
