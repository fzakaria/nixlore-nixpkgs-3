From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtl8812au: fix cross compiling and enable arm support
Date: Sun, 05 Jan 2020 13:17:05 +0000
Message-ID: <76967.rc363092594@nixpkgs.nixlore.dev>
In-Reply-To: <76967.patch.dd9410cf54de@nixpkgs.nixlore.dev>
References: <76967@nixpkgs.nixlore.dev> <76967.patch.dd9410cf54de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76967#discussion_r363092594
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/rtl8812au/default.nix b/pkgs/os-specific/linux/rtl8812au/default.nix
> @@ -35,7 +44,7 @@ stdenv.mkDerivation rec {
>      description = "Driver for Realtek 802.11ac, rtl8812au, provides the 8812au mod";
>      homepage = https://github.com/zebulon2/rtl8812au-driver-5.2.20;
>      license = licenses.gpl2;
> -    platforms = [ "x86_64-linux" "i686-linux" ];
> +    platforms = [ "x86_64-linux" "i686-linux" "armv6l-linux" "armv7l-linux" "aarch64-linux" ];

maybe use `platforms.linux`?
