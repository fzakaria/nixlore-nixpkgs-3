From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] yasr: init at 0.6.9
Date: Tue, 28 Feb 2017 10:33:12 +0000
Message-ID: <23188.rc103423192@nixpkgs.nixlore.dev>
In-Reply-To: <23188.patch.a0a144fdc4b0@nixpkgs.nixlore.dev>
References: <23188@nixpkgs.nixlore.dev> <23188.patch.a0a144fdc4b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23188#discussion_r103423192
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/yasr/20_maxpathlen b/pkgs/applications/audio/yasr/20_maxpathlen
> @@ -0,0 +1,11 @@
> +--- a/yasr/config.c.orig	2011-11-28 03:56:58.764995828 +0100
> ++++ a/yasr/config.c	2011-11-28 03:57:00.048967703 +0100
> +@@ -60,7 +60,7 @@
> +   int args, arg[16], *argp;
> +   int i, key, ln = 0, mode = 0;
> +   char *home, *ptr, *s;
> +-  char confname[MAXPATHLEN];
> ++  char confname[strlen(PACKAGE_DATA_DIR) + 10 + 1];

This one patch could be also sent upstream.
