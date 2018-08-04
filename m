From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Make python{2,3} version explicit
Date: Sat, 04 Aug 2018 22:41:53 +0000
Message-ID: <44446.rc207721302@nixpkgs.nixlore.dev>
In-Reply-To: <44446.rc207704438@nixpkgs.nixlore.dev>
References: <44446@nixpkgs.nixlore.dev> <44446.rc207704438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44446#discussion_r207721302
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/btfs/default.nix b/pkgs/os-specific/linux/btfs/default.nix
> @@ -20,7 +20,7 @@ stdenv.mkDerivation rec {
>  
>    preInstall = ''
>      substituteInPlace scripts/btplay \
> -      --replace "/usr/bin/env python" "${python}/bin/python"
> +      --replace "/usr/bin/env python" "${python3}/bin/python"

@FRidh Is it `${python3.interpreter}`, right?
