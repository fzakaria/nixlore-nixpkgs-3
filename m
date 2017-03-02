From: "jhhuh" <jhhuh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] eflite: init at 0.4.1
Date: Thu, 02 Mar 2017 13:56:41 +0000
Message-ID: <23336.rc103928398@nixpkgs.nixlore.dev>
In-Reply-To: <23336.rc103915959@nixpkgs.nixlore.dev>
References: <23336@nixpkgs.nixlore.dev> <23336.rc103915959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23336#discussion_r103928398
X-GitHub-Login: jhhuh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/eflite/buf-overflow b/pkgs/applications/audio/eflite/buf-overflow
> @@ -0,0 +1,22 @@
> [...]
> +   if (!fp) fp = fopen("/etc/es.conf", "r");
> +   if (!fp) return 1;
> +@@ -438,7 +438,7 @@
> +   char logname[200];
> + 
> +   if ((flags & 0xffff) > DEBUG) return;
> +-  sprintf(logname, "%s/es.log", getenv("HOME"));
> ++  sprintf(logname, sizeof(logname), "%s/es.log", getenv("HOME"));

@Mic92 The line was not responsible for the command line option "-d" I mentioned, but related to DEBUG flags in compile time. Indeed the use of wrong function "sprintf" causes a segment fault when we turn on the DEBUG flag.

Now an optional argument "debug" is added to control the DEBUG flag, and I also added another patch to avoid "format-security" error in the debug mode.
