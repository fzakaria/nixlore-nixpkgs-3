From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add MAINTAINERS file + associated policy / tools
Date: Tue, 01 Mar 2016 21:12:13 +0000
Message-ID: <13602.c190907562@nixpkgs.nixlore.dev>
In-Reply-To: <13602@nixpkgs.nixlore.dev>
References: <13602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13602#issuecomment-190907562
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> - This would probably fall under a general "Nixpkgs scope" topic (presumably maintained by me).

Please assign some more trusted reviewers for such things, we need all
of you alive.

Adding things should have a lower risk of breaking everything, 
hopefully…

> - Well, `pkgs/tools/misc` are just regular packages with meta.maintainers attributes, so no need to list them in MAINTAINERS.

Ah, so not all packages fall into such groups. Noted.

> - The kernel's MAINTAINERS file has an "R: ..." field to list designated reviewers, which could be useful for this (and maybe an analogous meta.reviewers attributes). And we could have some way to mark a package that anybody can update (maybe simply something like `meta.maintainers = [ community ]`).

meta.reviewers, probably — there are maintainers who can help with 
debugging an update, but a working update can be reviewed by whoever
agrees (in contrast to some other areas where there are some people who
are good at debugging such things, but wouldn't accept the 
responsibility of the final review).
