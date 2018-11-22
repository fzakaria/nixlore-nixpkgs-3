From: "krav" <krav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ceph: 12.2.7->13.2.4
Date: Thu, 22 Nov 2018 09:59:06 +0000
Message-ID: <49866.rc235663495@nixpkgs.nixlore.dev>
In-Reply-To: <49866.rc232178889@nixpkgs.nixlore.dev>
References: <49866@nixpkgs.nixlore.dev> <49866.rc232178889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49866#discussion_r235663495
X-GitHub-Login: krav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/ceph/0000-dont-hardcode-bin-paths.patch b/pkgs/tools/filesystems/ceph/0000-dont-hardcode-bin-paths.patch
> @@ -0,0 +1,22 @@
> [...]
> +index f19f74324c..53355b8185 100644
> +--- a/src/common/module.c
> ++++ b/src/common/module.c
> +@@ -66,7 +66,7 @@ int module_has_param(const char *module, const char *param)
> + 	char command[128];
> + 
> + 	snprintf(command, sizeof(command),
> +-		 "/sbin/modinfo -F parm %s | /bin/grep -q ^%s:",

Absolutely, fixed.
