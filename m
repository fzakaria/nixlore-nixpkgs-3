From: "nckx" <nckx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] util-linux: 2.33.2 -> 2.35.1
Date: Thu, 02 Apr 2020 17:34:06 +0000
Message-ID: <82132.rc402490373@nixpkgs.nixlore.dev>
In-Reply-To: <82132.rc402479425@nixpkgs.nixlore.dev>
References: <82132@nixpkgs.nixlore.dev> <82132.rc402479425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82132#discussion_r402490373
X-GitHub-Login: nckx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/util-linux/rtcwake-search-PATH-for-shutdown.patch b/pkgs/os-specific/linux/util-linux/rtcwake-search-PATH-for-shutdown.patch
> @@ -2,26 +2,68 @@ Search $PATH for the shutdown binary instead of hard-coding /sbin/shutdown,
> [...]
> -  -- nckx <github@tobias.gr>
>  --- a/include/pathnames.h
>  +++ b/include/pathnames.h
> -@@ -53,7 +53,7 @@
> +@@ -50,8 +50,8 @@
>   #ifndef _PATH_LOGIN
> - #define _PATH_LOGIN		"/bin/login"
> + # define _PATH_LOGIN		"/bin/login"

Maybe in some future C standard, to woo the Python kids :wink:

I don't understand the reason for inserting a random (harmless) space here though.
