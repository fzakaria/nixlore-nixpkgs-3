From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: enlightenment: module uses import-from-derivation
Date: Wed, 13 May 2020 11:28:41 +0000
Message-ID: <87678.c627921245@nixpkgs.nixlore.dev>
In-Reply-To: <87678@nixpkgs.nixlore.dev>
References: <87678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87678#issuecomment-627921245
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A new release of Enlightenment will happen very soon. The [Enlightenment DR 0.24.0-beta1 Release announcement](https://www.enlightenment.org/news/e24.0-beta1) highlights:

> * Reduced number of setuid tools (merged many into single system tool)

There are some changes regarding setuid programas discussed in the thread [[E-devel] Updates from E Development land](https://sourceforge.net/p/enlightenment/mailman/message/36918076/) from their development mailing list:

>  this requires the revamp i did of the setuid root tools and merging them all into
one root service daemon e spawns to do these things

> Setuid helper rewrite
> ---------------------
> 
> I merged all the functionality of the various setuid root tools e uses for
things like /sys/ fs backlight control etc. into a single daemon that hangs
about and e talks to via stdin/out. This reduces the number of these and has a
single access point now. This has replaced everything except the eeze mount
helper stuff in EFM, the new tool can replace the mounting/unmounting needs
and the code is there, but the way eeze works means I can't slot it in easily.
I have to rewrite the way EFM works to do this, but this is a nice "invisible
cleanup" that should provide a single gateway for permissions on who can run
this tool etc. and was necessary for the DDC stuff to not be glacially slow.

[Various security issues in setuid-root binary `enlightenment_system`](https://sourceforge.net/p/enlightenment/mailman/message/36994273/) has been reported but they have already been fixed.

My suggestion is to fix this issue starting with the [Enlightenment DR 0.24.0-beta1 Release](https://www.enlightenment.org/news/e24.0-beta1).
