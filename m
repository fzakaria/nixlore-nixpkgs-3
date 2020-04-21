From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MIME-type association: Calibre regularly makes itself the default application
Date: Tue, 21 Apr 2020 12:28:36 +0000
Message-ID: <85587.c617148663@nixpkgs.nixlore.dev>
In-Reply-To: <85587@nixpkgs.nixlore.dev>
References: <85587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85587#issuecomment-617148663
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just some links with pointers to the problem, until I have time to work on this:

existing bug reports at other places:
- https://www.mobileread.com/forums/showthread.php?t=134305&highlight=calibre+xdg-mime
- https://forums.gentoo.org/viewtopic-t-860098-start-0.html

According to [this Gentoo bug report](https://bugs.gentoo.org/show_bug.cgi?id=358065), xdg-utils might need to get patched:

> You need to patch xdg-utils on Gentoo to not adjust the default mimetype handlers when installing .desktop files instead.

Calibre uses `xdg-mime install` when setting up desktop integration: https://github.com/kovidgoyal/calibre/blob/master/src/calibre/linux.py#L906
