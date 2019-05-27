From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scalapack: Increase individual test timeout to prevent hydra failures
Date: Mon, 27 May 2019 20:34:49 +0000
Message-ID: <62128.rc287877986@nixpkgs.nixlore.dev>
In-Reply-To: <62128.rc287876925@nixpkgs.nixlore.dev>
References: <62128@nixpkgs.nixlore.dev> <62128.rc287876925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62128#discussion_r287877986
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/scalapack/default.nix b/pkgs/development/libraries/science/math/scalapack/default.nix
> @@ -30,6 +30,10 @@ stdenv.mkDerivation rec {
>        )
>    '';
>  
> +  # Increase individual test timeout from 1500s to 10000s because hydra's builds
> +  # sometimes fail due to this
> +  checkFlagsArray = [ "ARGS=--timeout 10000" ];

Probably confusing this with @GrahamcOfBorg's timeout, which is 3600, hydra has probably a much longer one. The current build of this package already takes about 1:30h
