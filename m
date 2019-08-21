From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linux: 5.2-rc7 -> 5.3-rc8
Date: Wed, 21 Aug 2019 02:40:06 +0000
Message-ID: <67111.rc315978283@nixpkgs.nixlore.dev>
In-Reply-To: <67111@nixpkgs.nixlore.dev>
References: <67111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67111#discussion_r315978283
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/modinst-arg-list-too-long_5.3.patch b/pkgs/os-specific/linux/kernel/modinst-arg-list-too-long_5.3.patch
> @@ -0,0 +1,12 @@
> [...]
> +--- a/scripts/Makefile.modinst
> ++++ b/scripts/Makefile.modinst
> +@@ -9,3 +9,4 @@ include scripts/Kbuild.include
> + include scripts/Kbuild.include
> +
> +-modules := $(sort $(shell cat $(if $(KBUILD_EXTMOD),$(KBUILD_EXTMOD)/)modules.order))
> ++modules := $(sort $(foreach f,$(wildcard $(MODVERDIR)/*.mod),$(shell \
> ++    grep -h '\.ko$$' '$f')))

Hm, did you check whether this patch is still needed? Like eg. build the kernel by adding a bunch of environment variables and see whether modules are properly installed.
