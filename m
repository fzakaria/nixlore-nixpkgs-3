From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linux: 5.2-rc7 -> 5.3-rc8
Date: Wed, 21 Aug 2019 06:15:48 +0000
Message-ID: <67111.rc316012707@nixpkgs.nixlore.dev>
In-Reply-To: <67111.rc315978283@nixpkgs.nixlore.dev>
References: <67111@nixpkgs.nixlore.dev> <67111.rc315978283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67111#discussion_r316012707
X-GitHub-Login: dtzWill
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

> Hm, did you check whether this patch is still needed? Like eg. build the kernel by adding a bunch of environment variables and see whether modules are properly installed.

As it is now, AFAICT no modules actually get installed :(.  Found out when went to reboot and expected modules weren't found... (somewhat surprised initrd generator didn't die during build or something,but shrug).

Removing this patch (64829de228144c7560d3cfb00629627453a7df40) builds and installs the modules.  I'm not sure what construction was previously running into argument length limits, but via notes here: 98842f84e2dfbb4f60b025cb75120de5afc700af (which links to kernel commit changing `Makefile.modinst`, hence the conflict) it might be possible it's no longer a problem.  Or maybe only shows up on Darwin or when cross-compiling or something O:).
