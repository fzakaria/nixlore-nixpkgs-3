From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] busybox: 1.27.2 -> 1.28.0
Date: Thu, 11 Jan 2018 11:14:18 +0000
Message-ID: <33584.rc160926950@nixpkgs.nixlore.dev>
In-Reply-To: <33584.patch.6956d66eaf58@nixpkgs.nixlore.dev>
References: <33584@nixpkgs.nixlore.dev> <33584.patch.6956d66eaf58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33584#discussion_r160926950
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/busybox/busybox-in-store.patch b/pkgs/os-specific/linux/busybox/busybox-in-store.patch
> @@ -1,23 +1,23 @@
> [...]
> +@@ -947,7 +947,7 @@ void FAST_FUNC run_applet_no_and_exit(int applet_no, const char *name, char **ar
>   static NORETURN void run_applet_and_exit(const char *name, char **argv)
>   {
>   #  if ENABLE_BUSYBOX
>  -	if (is_prefixed_with(name, "busybox"))
> -+	if (strstr(name, "busybox") != 0)
> - 		exit(busybox_main(argv));
> ++       if (strstr(name, "busybox") != 0)

probably a nitpick but the indention is a bit off here
