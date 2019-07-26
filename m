From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libva: 2.4.1 -> 2.5.0
Date: Fri, 26 Jul 2019 22:44:52 +0000
Message-ID: <65395.rc307931511@nixpkgs.nixlore.dev>
In-Reply-To: <65395.rc307930213@nixpkgs.nixlore.dev>
References: <65395@nixpkgs.nixlore.dev> <65395.rc307930213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65395#discussion_r307931511
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vaapi-vdpau/default.nix b/pkgs/development/libraries/vaapi-vdpau/default.nix
> @@ -13,23 +8,25 @@ stdenv.mkDerivation rec {
> [...]
>  
> -  patches = [ ./glext85.patch
> -              (fetchurl { url = "http://sources.gentoo.org/cgi-bin/viewvc.cgi/gentoo-x86/x11-libs/libva-vdpau-driver/files/libva-vdpau-driver-0.7.4-VAEncH264VUIBufferType.patch?revision=1.1";
> -                          name = "libva-vdpau-driver-0.7.4-VAEncH264VUIBufferType.patch";
> -                          sha256 = "166svcav6axkrlb3i4rbf6dkwjnqdf69xw339az1f5yabj72pqqs";
> -                        }) ];
> +  patches = [
> +    ./libva-vdpau-driver-0.7.4-glext-85.patch

To be honest, I don't understand the preference to fetch the patches from elsewhere. FWIW, I pulled all of the patches from Fedora except the last one, from Gentoo.
