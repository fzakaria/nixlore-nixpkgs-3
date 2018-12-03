From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libpng: 1.6.35 -> 1.6.36, license v2
Date: Mon, 03 Dec 2018 13:47:37 +0000
Message-ID: <51447.rc238273523@nixpkgs.nixlore.dev>
In-Reply-To: <51447.patch.6f986c8bdc92@nixpkgs.nixlore.dev>
References: <51447@nixpkgs.nixlore.dev> <51447.patch.6f986c8bdc92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51447#discussion_r238273523
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libpng/default.nix b/pkgs/development/libraries/libpng/default.nix
> @@ -25,14 +25,14 @@ in stdenv.mkDerivation rec {
>  
>    propagatedBuildInputs = [ zlib ];
>  
> -  doCheck = stdenv.hostPlatform == stdenv.buildPlatform;
> +  doCheck = true;

This will be still skipped for cross-builds, right?
