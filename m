From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Make cross compilation elegant
Date: Sat, 24 Jun 2017 14:46:58 +0000
Message-ID: <26805.rc123878597@nixpkgs.nixlore.dev>
In-Reply-To: <26805@nixpkgs.nixlore.dev>
References: <26805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26805#discussion_r123878597
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/ddrescue/default.nix b/pkgs/tools/system/ddrescue/default.nix
> @@ -15,13 +14,6 @@ stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [ lzip ];
>  
> -  doCheck = hostPlatform == buildPlatform;
> -
> -  ${if hostPlatform != buildPlatform then "crossPlatforms" else null} = [ ];

This should have been `configurePlatforms`, but that wasn't shows that isn't needed after all!
