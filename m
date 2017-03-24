From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] travis: sudo: true, to gain 4G of RAM, as per @domenkozar suggestion to fix #24200
Date: Fri, 24 Mar 2017 16:20:10 +0000
Message-ID: <24258.c289070224@nixpkgs.nixlore.dev>
In-Reply-To: <24258@nixpkgs.nixlore.dev>
References: <24258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24258#issuecomment-289070224
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Citing @edolstra wrt memory usage here: https://github.com/NixOS/nix/issues/421#issuecomment-67465452
> You can tell Nix to garbage-collect more aggressively:
>
> `GC_INITIAL_HEAP_SIZE=128k nix-env -qa`
>
> With this, `nix-env -qa` takes 235 MB on my laptop. (Without it, 471 MB.)
>
> You can also do:
>
> `echo 1 > /proc/sys/vm/overcommit_memory`
> 
> That should make the fork error go away.
