From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libhttpseverywhere: fix build (tests)
Date: Wed, 21 Mar 2018 10:48:59 +0000
Message-ID: <37546.rc176040659@nixpkgs.nixlore.dev>
In-Reply-To: <37546.rc176039528@nixpkgs.nixlore.dev>
References: <37546@nixpkgs.nixlore.dev> <37546.rc176039528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37546#discussion_r176040659
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libhttpseverywhere/default.nix b/pkgs/development/libraries/libhttpseverywhere/default.nix
> @@ -19,7 +19,7 @@ in stdenv.mkDerivation rec {
>  
>    doCheck = true;
>  
> -  checkPhase = "./httpseverywhere_test";
> +  checkPhase = "cd test && ./httpseverywhere_test && cd ..";

thanks, that look better.
