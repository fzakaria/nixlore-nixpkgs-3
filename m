From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Agda rework
Date: Tue, 05 May 2020 21:22:29 +0000
Message-ID: <76653.rc420414448@nixpkgs.nixlore.dev>
In-Reply-To: <76653.rc420394865@nixpkgs.nixlore.dev>
References: <76653@nixpkgs.nixlore.dev> <76653.rc420394865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76653#discussion_r420414448
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/agda/default.nix b/pkgs/build-support/agda/default.nix
> @@ -1,90 +1,71 @@
> [...]
> -  };
>  in
> -{ mkDerivation = args: let
> -      super = defaults self // args self;
> -      self  = super // extension self super;
> -    in stdenv.mkDerivation self;
> +{
> +  mkDerivation = args: stdenv.mkDerivation (args // defaults args);

My understanding is that `buildInputs` would be overwritten by `args`
