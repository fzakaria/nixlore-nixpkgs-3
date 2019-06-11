From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vapoursynth: split python module out
Date: Tue, 11 Jun 2019 23:48:04 +0000
Message-ID: <58859.rc292701848@nixpkgs.nixlore.dev>
In-Reply-To: <58859.patch.37b584491896@nixpkgs.nixlore.dev>
References: <58859@nixpkgs.nixlore.dev> <58859.patch.37b584491896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58859#discussion_r292701848
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vapoursynth/default.nix b/pkgs/development/libraries/vapoursynth/default.nix
> @@ -37,12 +37,22 @@ stdenv.mkDerivation rec {
>  
>    enableParallelBuilding = true;
>  
> +  outputs = [ "out" "dev" "python" ];
> +
> +  postInstall = ''
> +    moveToOutput include $dev
> +    moveToOutput lib/${python3.libPrefix} $python

Maybe `moveToOutput ${python3.sitePackages} $python` instead.
