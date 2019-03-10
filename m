From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ImageMagick: Converting from PDFs is broken with imagemagickBig (--with-gslib)
Date: Sun, 10 Mar 2019 23:00:17 +0000
Message-ID: <55118.c471363091@nixpkgs.nixlore.dev>
In-Reply-To: <55118@nixpkgs.nixlore.dev>
References: <55118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55118#issuecomment-471363091
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#55634 broke building zbar and thus electrum on my system. I don't think this issue really warranted breaking the build of dependencies just because an optional feature doesn't work...

So I started looking into the root cause of this. My understanding is that ghostscript has its own fork of lcms2 inside its codebase ("lcms2mt" directory). We build against it, as shown by build flags at compile time: `-DWHICH_CMS="lcms2mt"`. But then at runtime libgs ends up using liblcms2.so from the lcms2 derivation instead. This is bound to cause ABI problems which could manifest in SEGV.

The easiest fix is probably to do like Arch is currently doing: using systemwide lcms2 and removing Ghostscript's fork. I'll give it a shot.
