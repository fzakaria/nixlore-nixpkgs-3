From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Gnome 3.32
Date: Sun, 24 Mar 2019 16:05:07 +0000
Message-ID: <57027.c475972831@nixpkgs.nixlore.dev>
In-Reply-To: <57027@nixpkgs.nixlore.dev>
References: <57027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57027#issuecomment-475972831
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> They install the Makefile.in.in ....

Hmm, looks like that's the same structure as on nixos-unstable (`share/gettext/its` and `share/glib-2.0/gettext/po`). Looks like a messed up and read `glib_pkgdatadir` as `share/` and changed the `gettext_dir` to the wrong path. Currently checking that `vips` builds when we install `po/Makefile.in.in` and the gettext_dir is correct. I'll do a squash and rebase if it works.
