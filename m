From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: find -perm /mode doesn't work on Darwin
Date: Sat, 29 Aug 2015 07:34:54 +0000
Message-ID: <9044.c135952688@nixpkgs.nixlore.dev>
In-Reply-To: <9044@nixpkgs.nixlore.dev>
References: <9044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9044#issuecomment-135952688
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because it is using wrong find, not from findutils but whatever find
happens to be installed on the native OS, which is wrong.  It should be
using find from findutils as we should not assume anything about
programs which are not under nix control.

Reverting this commit would be a fix in the wrong direction.

Does anybody have an idea, how to fix it properly?

Drew Hess notifications@github.com writes:

> This change breaks OS X:
> 
> patching script interpreter paths in /nix/store/
> ry1xfxg5rm02caqzszjidqrgvzhp75hg-zlib-1.2.8
> find: -perm: /0100: illegal mode string
> 
> —
> Reply to this email directly or view it on GitHub.*
