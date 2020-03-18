From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update Aqbanking to 6.1.1
Date: Wed, 18 Mar 2020 02:21:48 +0000
Message-ID: <81176.rc394071818@nixpkgs.nixlore.dev>
In-Reply-To: <81176.patch.16088585c986@nixpkgs.nixlore.dev>
References: <81176@nixpkgs.nixlore.dev> <81176.patch.16088585c986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81176#discussion_r394071818
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/aqbanking/default.nix b/pkgs/development/libraries/aqbanking/default.nix
> @@ -8,16 +8,13 @@ in stdenv.mkDerivation rec {
> [...]
> -    urls = mkURLs [ "http://www.aquamaniac.de" "http://www2.aquamaniac.de" ];
> +  src = fetchurl {
> +    url = "https://www.aquamaniac.de/rdm/attachments/download/${releaseId}/${pname}-${version}.tar.gz";
>      inherit sha256;
>    };
>  
>    postPatch = ''
> +    sed -i '/^set_and_check(AQBANKING_INCLUDE_DIRS "@aqbanking_headerdir@")/i set_and_check(includedir "@includedir@")' aqbanking-config.cmake.in

A comment for why that's needed / why it's right would be good.
