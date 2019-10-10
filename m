From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: perl5.30.0-Gtk2-1 fails to build
Date: Thu, 10 Oct 2019 22:30:17 +0000
Message-ID: <70829.c540825710@nixpkgs.nixlore.dev>
In-Reply-To: <70829@nixpkgs.nixlore.dev>
References: <70829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70829#issuecomment-540825710
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've also encountered this.  I bisected it to 9baa018e2370dbd71e4dafc9d1393b9b0bb17fcb.

https://metacpan.org/release/Gtk2 says there's a newer version (1.24993) whose release notes say "Fix two test failures on newer versions of gtk+/gnome-shell/mutter".  However, updating to it does not fix this test failure.  :(

With 1.24993, the exact failure I'm getting is:

```
t/GdkPixbuf.t ...................... 1/112 
#   Failed test 'Don't crash on partial pixmap data'
#   at t/GdkPixbuf.t line 126.
GdkPixbuf-LOG **: gdk_pixbuf_from_pixdata() called on: at t/GdkPixbuf.t line 185.
GdkPixbuf-LOG **:       Encoding rle at t/GdkPixbuf.t line 185.
GdkPixbuf-LOG **:       Dimensions: 4 x 5 at t/GdkPixbuf.t line 185.
GdkPixbuf-LOG **:       Rowstride: 16, Length: 91 at t/GdkPixbuf.t line 185.
GdkPixbuf-LOG **:       Copy pixels == true at t/GdkPixbuf.t line 185.
# Looks like you failed 1 test of 112.
```
