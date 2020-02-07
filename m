From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fonts: provide opentype files for X11 bitmap fonts
Date: Fri, 07 Feb 2020 20:49:41 +0000
Message-ID: <75160.c583604928@nixpkgs.nixlore.dev>
In-Reply-To: <75160@nixpkgs.nixlore.dev>
References: <75160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75160#issuecomment-583604928
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good news: I sorted out the trouble with fonttosfnt in #75163. 
I also reproduced the issue @multun and @vxid described and I can say splitting the outputs seems to work:

* Installing the `otb` output works (apparently but I haven't tested extensively) for both X11 (using Xft) and GTK applications.

* Installing the `out` output works for X11 only (and console, optionally).

* Installing both still confuses pango resulting into broken glyphs. I opened an [issue](https://gitlab.gnome.org/GNOME/pango/issues/457) at pango about this.

The bad news is that fixed output and multiple outputs are incompatible so we'll have to choose one. I don't know if there is any workaround.

Another option I tried is renaming the font family to something like `nameOT` to avoid the confusion. It works but can't be done with fonttosfnt (yet, I could try to patch it); if the fonts are provided as BDFs it's pretty trivial to change the name with, say, `sed`.
