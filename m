From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] WIP: splitting packages into multiple outputs
Date: Sat, 23 Jan 2016 20:13:24 +0000
Message-ID: <7701.c174217335@nixpkgs.nixlore.dev>
In-Reply-To: <7701@nixpkgs.nixlore.dev>
References: <7701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7701#issuecomment-174217335
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mariadb was split outside this branch and without using the infrastructure for it; but anyway, the infrastructure itself really works well only for autotools-based packages ATM. In general, I was trying to be adaptive to actual use case of each package, i.e. which parts do make sense to be used without other parts.

I focused on splitting libraries that are in most closures and typically deep, so I expect most installations to see a significant reduction.

I had written some preliminary introduction to the branch but I suppose I haven't posted a link yet: http://lipa.ms.mff.cuni.cz/~cunav5am/nix/closure-size-notes.pdf
