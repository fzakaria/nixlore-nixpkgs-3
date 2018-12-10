From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] aarch64: ZHF for aarch64 (1/??)
Date: Mon, 10 Dec 2018 10:10:42 +0000
Message-ID: <51813.rc240150195@nixpkgs.nixlore.dev>
In-Reply-To: <51813.rc240147381@nixpkgs.nixlore.dev>
References: <51813@nixpkgs.nixlore.dev> <51813.rc240147381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51813#discussion_r240150195
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/beignet/default.nix b/pkgs/development/libraries/beignet/default.nix
> @@ -107,5 +107,7 @@ stdenv.mkDerivation rec {
>      license = licenses.lgpl21Plus;
>      maintainers = with maintainers; [ artuuge zimbatm ];
>      platforms = platforms.linux;
> +    # Requires libdrm_intel
> +    badPlatforms = [ "aarch64-linux" ];

Right, I don't that described or even affecting any processing in nixpkgs.
