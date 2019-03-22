From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Gnome 3.32
Date: Fri, 22 Mar 2019 17:21:37 +0000
Message-ID: <57027.c475706830@nixpkgs.nixlore.dev>
In-Reply-To: <57027@nixpkgs.nixlore.dev>
References: <57027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57027#issuecomment-475706830
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I already fixed the reference to the gettext directory in glib-gettextize, do we need to anything else here?

They install the `Makefile.in.in` [here](https://gitlab.gnome.org/GNOME/glib/blob/master/po/meson.build#L5) before it was changed but the script expects this now to be https://gitlab.gnome.org/GNOME/glib/blob/master/gio/meson.build#L970.

So I think we need a little fix upstream.
