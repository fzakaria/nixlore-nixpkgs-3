From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntp: fix a missed syscall in seccomp
Date: Mon, 11 Jun 2018 11:04:37 +0000
Message-ID: <41831.rc194366332@nixpkgs.nixlore.dev>
In-Reply-To: <41831.patch.f115afa5d5e3@nixpkgs.nixlore.dev>
References: <41831@nixpkgs.nixlore.dev> <41831.patch.f115afa5d5e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41831#discussion_r194366332
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ntp/seccomp.patch b/pkgs/tools/networking/ntp/seccomp.patch
> @@ -34,11 +34,12 @@ diff -urN ntp-4.2.8p10.orig/ntpd/ntpd.c ntp-4.2.8p10/ntpd/ntpd.c
> [...]
>   	SCMP_SYS(mmap2),
> -@@ -1211,6 +1216,7 @@
> +@@ -1211,6 +1216,8 @@
>   	SCMP_SYS(select),
>   	SCMP_SYS(setitimer),
>   	SCMP_SYS(setsid),
>  +        SCMP_SYS(setsockopt),
> ++        SCMP_SYS(openat),

Could try in parallel to send this patch upstream?
