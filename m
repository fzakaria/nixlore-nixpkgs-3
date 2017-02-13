From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodestudio: init at 17.1
Date: Mon, 13 Feb 2017 01:13:12 +0000
Message-ID: <22722.rc100711572@nixpkgs.nixlore.dev>
In-Reply-To: <22722.patch.bb728268b5f6@nixpkgs.nixlore.dev>
References: <22722@nixpkgs.nixlore.dev> <22722.patch.bb728268b5f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22722#discussion_r100711572
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/kodestudio/default.nix b/pkgs/applications/editors/kodestudio/default.nix
> @@ -0,0 +1,139 @@
> [...]
> +      else if stdenv.system == "x86_64-linux"  then "1kddisnvlk48jip6k59mw3wlkrl7rkck2lxpaghn0gfx02cvms5f"
> +      else if stdenv.system == "x86_64-darwin" then "0bz7zyx08wi2cdm6qqcmdkn6p1gpsakrfmz9542a2jaxxzqaajv2"
> +      else if stdenv.system == "i686-cygwin"   then "1izp42afrlh4yd322ax9w85ki388gnkqfqbw8dwnn4k3j7r5487z"
> +      else throw "Unsupported system: ${stdenv.system}";
> +
> +  urlBase = "https://github.com/Kode/KodeStudio/releases/download/v${version}/KodeStudio-";
> +
> +  urlStr = if stdenv.system == "i686-linux"    then urlBase + "linux32.tar.gz"

Some lines above `i686-linux` is unsupported.
