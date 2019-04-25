From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use a NixOS module for generating the gdk-pixbuf loaders cache.
Date: Thu, 25 Apr 2019 12:16:17 +0000
Message-ID: <42562.c486647822@nixpkgs.nixlore.dev>
In-Reply-To: <42562@nixpkgs.nixlore.dev>
References: <42562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42562#issuecomment-486647822
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Lots of apps are already wrapped to set `GDK_PIXBUF_MODULE_FILE` to the one from librsvg. And XFCE and Plasma NixOS modules want to ensure that *all* GTK apps are able to load SVG icons (presumably so they can load desktop-provided SVG icons to look more integrated).

Maybe we should somehow include the SVG loader inside the gdk_pixbuf package (or a wrapped package that everything uses) so that anything that uses gdk_pixbuf automatically gets SVG support and this mess with `GDK_PIXBUF_MODULE_FILE` no longer exists?
