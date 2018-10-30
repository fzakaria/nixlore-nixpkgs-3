From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rstudioWrapper: include desktop file
Date: Tue, 30 Oct 2018 21:23:57 +0000
Message-ID: <49488.rc229491562@nixpkgs.nixlore.dev>
In-Reply-To: <49488.patch.a898f88d5792@nixpkgs.nixlore.dev>
References: <49488@nixpkgs.nixlore.dev> <49488.patch.a898f88d5792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49488#discussion_r229491562
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/wrapper-rstudio.nix b/pkgs/development/r-modules/wrapper-rstudio.nix
> @@ -19,14 +19,15 @@ stdenv.mkDerivation rec {
>    fixLibsR = "fix_libs.R";
>    installPhase = ''
>      mkdir $out
> +    cp -r ${rstudio}/share $out

What about sym-linking since the derivation needs to be wrapped anyway?
