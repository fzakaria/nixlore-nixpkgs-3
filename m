From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gst-launch-1.0 needs glib-networking for SSL/TLS support
Date: Sat, 02 Nov 2019 22:06:42 +0000
Message-ID: <72579.c549085457@nixpkgs.nixlore.dev>
In-Reply-To: <72579@nixpkgs.nixlore.dev>
References: <72579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72579#issuecomment-549085457
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They mentioned `wrapGAppsHook` because if `glib-networking` was added to `buildInputs` it would have produced a script to export 
```
GIO_EXTRA_MODULES=/nix/store/q96w3zn26siwl9nz9hq9nvhva6sp78q4-glib-networking-2.62.1/lib/gio/modules
```

So your issue would have been solved if `gst-launch-1.0` was wrapped and that entry was added for glib-networking's gio module.

What we do in nixos, for applications that need glib-networking functionality but aren't wrapped, is set it in the global nixos environment
https://github.com/NixOS/nixpkgs/blob/5f5bfce078257ba9a882aaccf0bd8ac3d0232e78/nixos/modules/services/desktops/gnome3/glib-networking.nix#L29

I'm not sure if we should add `glib-networking` into gstreamer and wrap the example programs, but that would be the solution to this issue. For any application that uses gstreamer and gilb-networking, they'll use `wrapGAppsHook` and the environment for which the program should run will be ensured correctly.
