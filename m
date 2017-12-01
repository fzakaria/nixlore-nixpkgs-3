From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cups: 2.2.2 -> 2.2.6
Date: Fri, 01 Dec 2017 09:42:50 +0000
Message-ID: <32207.rc154303911@nixpkgs.nixlore.dev>
In-Reply-To: <32207.rc154280623@nixpkgs.nixlore.dev>
References: <32207@nixpkgs.nixlore.dev> <32207.rc154280623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32207#discussion_r154303911
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/default.nix b/pkgs/misc/cups/default.nix
> @@ -96,7 +101,8 @@ stdenv.mkDerivation rec {
>        for f in "$out"/lib/systemd/system/*; do
>          substituteInPlace "$f" \
>            --replace "org.cups.cupsd" "cups" \
> -          --replace "org.cups." ""
> +          --replace "org.cups." "" \
> +          --replace /var/run /run

Ah, right, I remember now.  We even have a symlink on NixOS, so it seems unlikely to break anything.
