From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rictydiminished-with-firacode: fonttools requires python3
Date: Mon, 04 Nov 2019 08:21:20 +0000
Message-ID: <72762.rc341934408@nixpkgs.nixlore.dev>
In-Reply-To: <72762.patch.4f4f51113755@nixpkgs.nixlore.dev>
References: <72762@nixpkgs.nixlore.dev> <72762.patch.4f4f51113755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72762#discussion_r341934408
X-GitHub-Login: FRidh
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

why is it using pythonFull? Please try without
