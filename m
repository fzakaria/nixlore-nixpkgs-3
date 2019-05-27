From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scalapack: Increase individual test timeout to prevent hydra failures
Date: Mon, 27 May 2019 20:27:34 +0000
Message-ID: <62128.rc287876925@nixpkgs.nixlore.dev>
In-Reply-To: <62128.patch.16c66f66aefc@nixpkgs.nixlore.dev>
References: <62128@nixpkgs.nixlore.dev> <62128.patch.16c66f66aefc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62128#discussion_r287876925
X-GitHub-Login: markuskowa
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

The Hydra build timeout is 3600 s?
