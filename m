From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mariadb: remove development components
Date: Wed, 23 Oct 2019 06:18:42 +0000
Message-ID: <70924.rc337865957@nixpkgs.nixlore.dev>
In-Reply-To: <70924.patch.144735a049a2@nixpkgs.nixlore.dev>
References: <70924@nixpkgs.nixlore.dev> <70924.patch.144735a049a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70924#discussion_r337865957
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -16332,6 +16332,12 @@ let
>        url = mirror://cpan/authors/id/M/MZ/MZSANFORD/Sys-CPU-0.61.tar.gz;
>        sha256 = "1r6976bs86j7zp51m5vh42xlyah951jgdlkimv202413kjvqc2i5";
>      };
> +    patches = [
> +      # Bug #95400 for Sys-CPU: Tests fail on ARM and AArch64 Linux
> +      # https://rt.cpan.org/Public/Bug/Display.html?id=95400
> +      ../development/perl-modules/perl-SysCPU-Add-support-for-cpu_type-on-ARM-and-AArch64-Linux-pl.patch
> +      ../development/perl-modules/perl-SysCPU-cpu_clock-can-be-undefined-on-an-ARM.patch

Same:

https://rt.cpan.org/Ticket/Attachment/1388036/737125/0002-cpu_clock-can-be-undefined-on-an-ARM.patch
