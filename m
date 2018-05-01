From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tbs: updated to kernel-4.14
Date: Tue, 01 May 2018 14:31:35 +0000
Message-ID: <39389.rc185234630@nixpkgs.nixlore.dev>
In-Reply-To: <39389.patch.9b99738c84df@nixpkgs.nixlore.dev>
References: <39389@nixpkgs.nixlore.dev> <39389.patch.9b99738c84df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39389#discussion_r185234630
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/tbs/default.nix b/pkgs/os-specific/linux/tbs/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +      -e 's,^OUTDIR ?= /lib/modules,OUTDIR ?= ${kernel.dev}/lib/modules,' \
> +      -e 's,^SRCDIR ?= /lib/modules,SRCDIR ?= ${kernel.dev}/lib/modules,'
> +  '';
> +
> +  buildFlags = [ "VER=${kernel.modDirVersion}" ];
> +  installFlags = [ "DESTDIR=$(out)" ];
> +
> +  hardeningDisable = [ "pic" "format" ];

I think `hardeningDisable = [ "all" ];` is the safest thing to do with kernel modules.
