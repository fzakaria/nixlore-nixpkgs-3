From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: A sensible config.cache in our stdenv to speed up autoconf builds?
Date: Tue, 12 Apr 2016 13:23:28 +0000
Message-ID: <14586.c208902286@nixpkgs.nixlore.dev>
In-Reply-To: <14586@nixpkgs.nixlore.dev>
References: <14586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14586#issuecomment-208902286
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat that'd be nice, but doesn't feel like a widely supported mechanism. This seems like it's supported, and could save a massive amount of work.

At the same time, from [here](https://www.gnu.org/software/autoconf/manual/autoconf-2.65/html_node/Cache-Files.html):

> It is wrong to try to distribute cache files for particular system types. There is too much room for error in doing that, and too much administrative overhead in maintaining them. For any features that can't be guessed automatically, use the standard method of the canonical system type and linking files (see Manual Configuration).
> 
> The site initialization script can specify a site-wide cache file to use, instead of the usual per-program cache. In this case, the cache file gradually accumulates information whenever someone runs a new configure script. (Running configure merges the new cache results with the existing cache file.) This may cause problems, however, if the system configuration (e.g., the installed libraries or compilers) changes and the stale cache file is not deleted.

So they say it's wrong to distribute these files, but I think Nix might be in a unique place where there is actually very little room for error in "distributing" them. Right? Because we're not distributing the file itself but instructions on how to build it, and operate in a closed world with very few implicit dependencies. We'd probably need to be careful around SSE3 detection and such.

If so, we could run a "dummy" `configure` once during the `stdenv` build (to build knowledge, with a ton of the standard checks turned on), and then automatically add `--config-cache ${config-cache}` to all our autoconf flags.
