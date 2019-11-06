From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnome3.gnome-boxes: add glib-networking
Date: Wed, 06 Nov 2019 01:09:37 +0000
Message-ID: <72853.c550094921@nixpkgs.nixlore.dev>
In-Reply-To: <72853@nixpkgs.nixlore.dev>
References: <72853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72853#issuecomment-550094921
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Personally, I am not a fan of NixOS modules for adding functionality to apps, especially when the functionality is facilitated by binary files. In addition to being impure, which is yuck, issues can happen even in supposedly ABI stable libraries like gdk-pixbuf.

The module is mostly there precisely for the cases when we miss some application needing to access HTTPS, but not all users have it enabled. And having it enabled covers the missing dependency, furthering its own necessity – not exactly fair.

So for now, we are fixing the missing dependencies. Hopefully, we will disable the module by default soon. Same for other similar env vars like `GDK_PIXBUF_MODULE_FILE` and `GST_PLUGIN_SYSTEM_PATH_1_0`, though in the latter case we should probably convert derivations depending on gstreamer plug-ins into multi-level derivations to avoid rebuilds when adding ugly plugins or something.

Note that the situation with glib-networking might be more complicated as potentially every glib application allowing users to work with files through gio should probably have that included, so that user can open remote files over HTTPS. Maybe we should add it to glib directly.
