From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qtwebkit: fix path for libgdk-x11-2.0, it's in gtk2 apparently
Date: Mon, 29 Apr 2019 16:41:07 +0000
Message-ID: <60420.rc279443840@nixpkgs.nixlore.dev>
In-Reply-To: <60420.patch.c29b17eecbeb@nixpkgs.nixlore.dev>
References: <60420@nixpkgs.nixlore.dev> <60420.patch.c29b17eecbeb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60420#discussion_r279443840
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-4.x/4.8/dlopen-webkit-nsplugin.diff b/pkgs/development/libraries/qt-4.x/4.8/dlopen-webkit-nsplugin.diff
> @@ -20,7 +20,7 @@ index 2fe69d1..b658e4a 100644
>       // The code below has the same effect as this one:
>       // Display *gdkDisplay = gdk_x11_display_get_xdisplay(gdk_display_get_default());
>  -    QLibrary library(QLatin1String("libgdk-x11-2.0"), 0);
> -+    QLibrary library(QLatin1String("@gdk_pixbuf@/lib/libgdk-x11-2.0"), 0);
> ++    QLibrary library(QLatin1String("@gtk@/lib/libgdk-x11-2.0"), 0);

You should remove

https://github.com/NixOS/nixpkgs/blob/c29b17eecbeb0798ff3148c3a23978261f3348df/pkgs/development/libraries/qt-4.x/4.8/default.nix#L103
