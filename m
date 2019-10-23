From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mariadb: remove development components
Date: Wed, 23 Oct 2019 06:35:36 +0000
Message-ID: <70924.rc337870054@nixpkgs.nixlore.dev>
In-Reply-To: <70924.rc337865898@nixpkgs.nixlore.dev>
References: <70924@nixpkgs.nixlore.dev> <70924.rc337865898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70924#discussion_r337870054
X-GitHub-Login: Izorkin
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

Thanks, fixed.
