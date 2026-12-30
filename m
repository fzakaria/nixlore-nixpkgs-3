From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam: unset GDK_PIXBUF_MODULE_FILE
Date: Wed, 30 Dec 2026 23:55:38 +0000
Message-ID: <609586.c8238606601@nixpkgs.nixlore.dev>
In-Reply-To: <609586@nixpkgs.nixlore.dev>
References: <609586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609586#issuecomment-8238606601
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case it helps I am running Steam from `programs.steam.enable` on a recent nixos-unstable.

I found something that may be relevant: the process with command line `~/.local/share/Steam/steamrt64/steam -steam-lifetime-fd=3 -srt-logger-opened` has the following entries in its `/proc/PID/maps` when running normally:

```
/usr/lib/x86_64-linux-gnu/gdk-pixbuf-2.0/2.10.0/loaders/libpixbufloader-png.so
/usr/lib/x86_64-linux-gnu/libgdk_pixbuf-2.0.so.0.4200.2
```

but when `GDK_PIXBUF_MODULE_FILE` is set the `libpixbufloader-png.so` entry is absent. I'm guessing the icon is a PNG, so it can't decode it.
