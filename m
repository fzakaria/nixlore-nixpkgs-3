From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Gnome 3.32
Date: Fri, 22 Mar 2019 04:23:15 +0000
Message-ID: <57027.c475489408@nixpkgs.nixlore.dev>
In-Reply-To: <57027@nixpkgs.nixlore.dev>
References: <57027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57027#issuecomment-475489408
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failure with `vips` being unable to run `glib-gettextize` revealed that the `Makefile.in.in` in glib is missing?

We need to trigger https://gitlab.gnome.org/GNOME/glib/blob/master/meson.build#L1998
Though they're installing that to the wrong directory since they moved it.
