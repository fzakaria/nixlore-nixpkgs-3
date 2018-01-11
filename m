From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] busybox: 1.27.2 -> 1.28.0
Date: Thu, 11 Jan 2018 11:14:31 +0000
Message-ID: <33584.rc160927051@nixpkgs.nixlore.dev>
In-Reply-To: <33584.patch.6956d66eaf58@nixpkgs.nixlore.dev>
References: <33584@nixpkgs.nixlore.dev> <33584.patch.6956d66eaf58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33584#discussion_r160927051
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/busybox/busybox-in-store.patch b/pkgs/os-specific/linux/busybox/busybox-in-store.patch
> @@ -1,23 +1,23 @@
> [...]
> -
> +@@ -1045,7 +1045,7 @@ int main(int argc UNUSED_PARAM, char **argv)
> +
>   	lbb_prepare("busybox" IF_FEATURE_INDIVIDUAL(, argv));
>   # if !ENABLE_BUSYBOX
>  -	if (argv[1] && is_prefixed_with(bb_basename(argv[0]), "busybox"))
> -+	if (argv[1] && strstr(bb_basename(argv[0]), "busybox") != 0)
> ++       if (argv[1] && strstr(bb_basename(argv[0]), "busybox") != 0)

probably a nitpick but the indention is a bit off here
