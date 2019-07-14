From: "spacekookie" <spacekookie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [r19.03] dosbox: add patches for CVE-2019-7165 & CVE-2019-12594
Date: Sun, 14 Jul 2019 23:13:55 +0000
Message-ID: <64729.rc303265694@nixpkgs.nixlore.dev>
In-Reply-To: <64729.rc303263497@nixpkgs.nixlore.dev>
References: <64729@nixpkgs.nixlore.dev> <64729.rc303263497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64729#discussion_r303265694
X-GitHub-Login: spacekookie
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

@andir Oh I was mostly under the assumption that keeping patches like this in `nixpkgs` directly was considered better form than to fetch them from somewhere during build time
