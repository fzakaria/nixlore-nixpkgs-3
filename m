From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brlaser: fix $out
Date: Wed, 19 Dec 2018 00:02:16 +0000
Message-ID: <52502.rc242750860@nixpkgs.nixlore.dev>
In-Reply-To: <52502.patch.04405f65f96d@nixpkgs.nixlore.dev>
References: <52502@nixpkgs.nixlore.dev> <52502.patch.04405f65f96d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52502#discussion_r242750860
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/brlaser/default.nix b/pkgs/misc/cups/drivers/brlaser/default.nix
> @@ -14,7 +14,12 @@ stdenv.mkDerivation rec {
>    nativeBuildInputs = [ cmake ];
>    buildInputs = [ zlib cups ];
>  
> -  cmakeFlags = [ "-DCUPS_SERVER_BIN=lib/cups" "-DCUPS_DATA_DIR=share/cups" ];

You can use `cmakeFlags = [ "-DCUPS_SERVER_BIN=${placeholder "out"}/lib/cups" "-DCUPS_DATA_DIR=${placeholder "out"}/share/cups" ]`
