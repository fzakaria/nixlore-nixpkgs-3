From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] stig: init at 0.10.1a0
Date: Sat, 24 Aug 2019 15:51:53 +0000
Message-ID: <67233.rc317365914@nixpkgs.nixlore.dev>
In-Reply-To: <67233.rc317353914@nixpkgs.nixlore.dev>
References: <67233@nixpkgs.nixlore.dev> <67233.rc317353914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67233#discussion_r317365914
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16951,6 +16951,8 @@ in
>  
>    starship = callPackage ../tools/misc/starship { };
>  
> +  stig = callPackage ../applications/networking/p2p/stig { python = python3; };

Definitely not trying to discourage criticism :) I get your point, although I'm not sure I agree that this is a good time for it. The official deprecation being so close, we can just do the default transition afterwards.

Anyway I think python2/python3 is a very special case, that will not be repeated. I'd be very surprised if anyone would make the same mistake with python4. I'd even be surprised if there ever *was* a python4, due to the negative connotations alone.

But the fact is that currently python2 *is* the default, and changing that in a single expression is just going to be confusing for little gain. If we want to switch, we can just grep for `python3`. If you feel strongly about it, you can make your case in the migration issue or on discord and see if other people (especially the main python maintainer FRidth) agree and then work on changing the default.
