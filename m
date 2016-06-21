From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ibus: fix #16292
Date: Tue, 21 Jun 2016 15:52:20 +0000
Message-ID: <16399.c227484442@nixpkgs.nixlore.dev>
In-Reply-To: <16399@nixpkgs.nixlore.dev>
References: <16399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16399#issuecomment-227484442
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The given link specifies GDK_PIXBUF_MODULE_FILE as a write to location. So clearly, GDK_PIXBUF_MODULE_FILE can not point to a file in the nix store.

This is not what the documentation says. The documentation says,

> Normally, the output of gdk-pixbuf-queryloaders is written to libdir/gdk-pixbuf-2.0/2.10.0/loaders.cache, where gdk-pixbuf looks for it by default. If it is written to some other location, the environment variable GDK_PIXBUF_MODULE_FILE can be set to point gdk-pixbuf at the file. 

In other words, `GDK_PIXBUF_MODULE_FILE` is the location that gdk-pixbuf searches for a `loaders.cache` file, so it needs to be set _if_ the `loaders.cache` is not in the default location. (For Nixpkgs, it is not in the default location.)

Also, `GDK_PIXBUF_MODULEDIR` affects only the `gdk-pixbuf-query-loaders` command.
