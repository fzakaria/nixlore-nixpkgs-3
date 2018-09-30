From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_gnome3:_3.28_=E2=86=92_3.30?=
Date: Sun, 30 Sep 2018 11:43:21 +0000
Message-ID: <45950.c425714852@nixpkgs.nixlore.dev>
In-Reply-To: <45950@nixpkgs.nixlore.dev>
References: <45950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45950#issuecomment-425714852
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While investigating some issue of my own, I went through the commits on the 'gnome-3.30' branch (was looking to see if bumping gdk-pixbuf resolved it, not sure yet!) and noticed a bump to network-manager-applet: 3dfd2fa02ac4ecbf764955a6e8abee91458a0506

Hopefully this is the right place for comments about that--  in an even more happenstance I was going through that project's commits and, well, here: https://gitlab.gnome.org/GNOME/network-manager-applet/compare/1.8.18~10...master (10 commits before the tag through current master)

Particularly the fact that a flurry of commits before the tag about show_all() that apparently needed to be reverted after, having this to say about it: ([linky](https://gitlab.gnome.org/GNOME/network-manager-applet/commit/f3b84748bb3377d503254a387da0f47fddbdcf9c))

> This broke gnome-control-center and nm-connection-editor,
> which call gtk_widget_show_all().
> 
> Two offending gtk_widget_show_all() calls by nm-connection-editor
> were removed in response to the issue for nm-openvpn's certificate
> password ([1], [2], [3], [4]). Of course, older versions of nm-c-e
> and all versions of gnome-control-center are still broken by the change.
> 
> However, there are other issues like missing 802-1x tabs [5].
> 
> It's not acceptable to break existing users of libnma. Even if they
> possibly should be fixed.
> 
> For the moment, revert the patches.

So all of this was a long-winded way of giving you a heads-up -- if nothing else something to keep an eye out for since in case there are problems. :D.

Thanks for working on this!
