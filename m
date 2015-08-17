From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: Emacs now can access all NixOS info files
Date: Mon, 17 Aug 2015 16:18:16 +0000
Message-ID: <8519.c131877428@nixpkgs.nixlore.dev>
In-Reply-To: <8519@nixpkgs.nixlore.dev>
References: <8519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8519#issuecomment-131877428
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interestingly enough, this seems to require _removing_ some code, not
adding.

`man 1 info` says:

   The first non-option argument, if present, is the menu entry to
   start from; it is searched for in all `dir' files along INFOPATH.
   If it is not present, info merges all`dir' files and shows the
   result. Any remaining arguments are treated as the names of menu
   items relative to the initial node visited.

so I did what @edolstra proposed:

https://github.com/NixOS/nixpkgs/compare/0ccf8eae2fde05fe196c39f0c7b7b70af8752a28...oxij:fix-info?expand=1

(test it, but don't merge it yet)

and it suddenly works with both `info` and inside of Emacs (don't forget
to restart it!) without any `$INFOPATH` manipulations like moving the
dir with `info/dir` in `$INFOPATH` around so that it would be the first
element or whatnot.

Now the problem is that `nix-env` doesn't generate `info/dir` files, it
actually drops them out:

https://github.com/NixOS/nix/blob/master/corepkgs/buildenv.pl#L40

/cc @edolstra
