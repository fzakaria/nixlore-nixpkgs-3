From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Programs using gdk_pixbuf 2.38 crash with 2.36 loaders from system
Date: Sat, 16 Mar 2019 11:05:01 +0000
Message-ID: <54278.c473520758@nixpkgs.nixlore.dev>
In-Reply-To: <54278@nixpkgs.nixlore.dev>
References: <54278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54278#issuecomment-473520758
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tested @fare's solution with GnuCash and it also works correctly! I've only needed to unset the `GDK_PIXBUF_MODULE_FILE` (`GI_TYPELIB_PATH` isn't set in my environment and GnuCash runs fine with the default `GIO_EXTRA_MODULES`)

This also fixes unstable's Inkscape that has been segfaulting like GnuCash.

Thank you for the temporary fix!
