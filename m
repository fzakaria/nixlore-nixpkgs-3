From: "ijaketak" <ijaketak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rictydiminished-with-firacode: fonttools requires python3
Date: Mon, 04 Nov 2019 13:44:12 +0000
Message-ID: <72762.rc342055027@nixpkgs.nixlore.dev>
In-Reply-To: <72762.rc341934408@nixpkgs.nixlore.dev>
References: <72762@nixpkgs.nixlore.dev> <72762.rc341934408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72762#discussion_r342055027
X-GitHub-Login: ijaketak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/rictydiminished-with-firacode/default.nix b/pkgs/data/fonts/rictydiminished-with-firacode/default.nix
> @@ -27,7 +27,7 @@ stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [
>      fontforge
> -    (pythonFull.withPackages (ps: [
> +    (python3Full.withPackages (ps: [

It seems python3 is sufficient.
