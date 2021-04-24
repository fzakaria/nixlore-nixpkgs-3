From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unstable part of version instead of pname
Date: Sat, 24 Apr 2021 21:20:42 +0000
Message-ID: <68518.c826155087@nixpkgs.nixlore.dev>
In-Reply-To: <68518@nixpkgs.nixlore.dev>
References: <68518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68518#issuecomment-826155087
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> nixpkgs is a mess and i can't clean it up :/

It will be a sprintable job after all

> there are arguments against unstable in pname (nix-env breakes)

And, thinking about the repology issue, unstable in pname is treated as pname, so that 'blob-unstable' is different from 'blob'.


> if unstable is better a prefix or suffx to version might be subjective, so we might just vote what feels better if we don't find objective arguments...

Prefix is better. It is an important information, and putting it before the version numbering makes it clear.

> maybe we can remove unstable alltogether because YYYY-MM-DD is clearly not an official release (is there a case where it is? https://calver.org/ uses dots)

youtube-dl uses dots too, but I think we can't blindly suppose no one will write its releases that way. Putting `unstable-YYYY-MM-DD` makes it unambiguous.

> 
> anyone want to bring this forward?

I am merely converting everything I am touching to that format, and applying some manual cleanups
