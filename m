From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] osquery: init at 2.5.2
Date: Thu, 13 Jul 2017 07:12:57 +0000
Message-ID: <27347.rc127142900@nixpkgs.nixlore.dev>
In-Reply-To: <27347.patch.53426f6cb93f@nixpkgs.nixlore.dev>
References: <27347@nixpkgs.nixlore.dev> <27347.patch.53426f6cb93f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27347#discussion_r127142900
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/osquery/platform-nixos.patch b/pkgs/tools/system/osquery/platform-nixos.patch
> @@ -0,0 +1,22 @@
> [...]
> +index 3dd34516..f53ca83a 100644
> +--- a/tools/get_platform.py
> ++++ b/tools/get_platform.py
> +@@ -26,6 +26,8 @@ DEBIAN_VERSION = "/etc/debian_version"
> + GENTOO_RELEASE = "/etc/gentoo-release"
> + 
> + def _platform():
> ++    return ("nixos", "nixos")

To bad that they have no support for `/etc/os-release`. The only disadvantage of this patch is, that it won't work on non-nixos. Also I don't how many people would use osqueryd that way.
