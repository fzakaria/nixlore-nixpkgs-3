From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_gnome3:_3.26_=E2=86=92_3.28?=
Date: Mon, 19 Mar 2018 19:43:28 +0000
Message-ID: <36893.c374344620@nixpkgs.nixlore.dev>
In-Reply-To: <36893@nixpkgs.nixlore.dev>
References: <36893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36893#issuecomment-374344620
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried to build `fwupd`, but got stuck on `gtk2`:
```
make[2]: Entering directory '/build/gtk+-2.24.32/demos'
/nix/store/4c1nzhvq5a67yfvsiccbvrp7adjqak10-gdk-pixbuf-2.36.11-dev/bin/gdk-pixbuf-csource --raw --build-list            \
        apple_red  ./apple-red.png      \
                gnome_foot ./gnome-foot.png     \
        > test-inline-pixbufs.h                         \
|| (rm -f test-inline-pixbufs.h && false)

(process:26437): GdkPixbuf-WARNING **: 19:21:24.288: Cannot open pixbuf loader module file '/nix/store/l6kpwvhy355h2b65zlfcxp8kax2y75jl-gdk-pixbuf-2.36.11/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache': No such file 

This likely means that your installation is broken.
Try running the command
  gdk-pixbuf-query-loaders > /nix/store/l6kpwvhy355h2b65zlfcxp8kax2y75jl-gdk-pixbuf-2.36.11/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache
to make things work again for the time being.
failed to load "./apple-red.png": Couldn't recognize the image file format for file './apple-red.png'
```

`gdk-pixbuf-2.36.7` have this `loaders.cache` file, but `2.36.11` doesn't.

I'm guessing the problem is that `setupHook` now doesn't run (can't find it in the logs at least) when the build is done with meson? https://github.com/NixOS/nixpkgs/blob/gnome-3.28/pkgs/development/libraries/gdk-pixbuf/default.nix#L19
