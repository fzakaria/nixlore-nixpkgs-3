From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [r19.03] dosbox: add patches for CVE-2019-7165 & CVE-2019-12594
Date: Mon, 15 Jul 2019 06:19:00 +0000
Message-ID: <64729.rc303296879@nixpkgs.nixlore.dev>
In-Reply-To: <64729.rc303263497@nixpkgs.nixlore.dev>
References: <64729@nixpkgs.nixlore.dev> <64729.rc303263497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64729#discussion_r303296879
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/dosbox/default.nix b/pkgs/misc/emulators/dosbox/default.nix
> @@ -8,6 +8,20 @@ stdenv.mkDerivation rec {
>      sha256 = "1ksp1b5szi0vy4x55rm3j1y9wq5mlslpy8llpg87rpdyjlsk0xvh";
>    };
>  
> +  patches = [
> +    (fetchpatch {
> +      name = "cve-2019-7165.patch";
> +      url = "https://salsa.debian.org/debian/dosbox/raw/30989a35ee478f8f4bc8e167fccbf92fc77e1519/debian/patches/cve-2019-7165.patch?inline=false";

@spacekookie: I'm not aware of that, actually the contrary is documented ATM https://nixos.org/nixpkgs/manual/#sec-patches  It depends a little on the particular case, but usually/generally I think it's better to fetch.
