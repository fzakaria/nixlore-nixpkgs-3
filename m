From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim-configurable: fix python support
Date: Sat, 28 Jul 2018 07:42:00 +0000
Message-ID: <44167.rc205936201@nixpkgs.nixlore.dev>
In-Reply-To: <44167.patch.5b211b6f4c83@nixpkgs.nixlore.dev>
References: <44167@nixpkgs.nixlore.dev> <44167.patch.5b211b6f4c83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44167#discussion_r205936201
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/configurable.nix b/pkgs/applications/editors/vim/configurable.nix
> @@ -113,11 +113,9 @@ in stdenv.mkDerivation rec {
>    ]
>    ++ stdenv.lib.optionals pythonSupport [
>      "--enable-python${if isPython3 then "3" else ""}"
> -  ]
> -  ++ stdenv.lib.optionals (pythonSupport && stdenv.isDarwin) [  # Why only for Darwin?
> -    "--enable-python${if isPython3 then "3" else ""}interp=yes" # Duplicate?
> +    "--enable-python${if isPython3 then "3" else ""}interp=yes"

because this line (`pythonXInterp`) is in line with the other flags.
