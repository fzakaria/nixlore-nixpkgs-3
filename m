From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clingcon: init at 3.3.0
Date: Sun, 08 Mar 2020 11:52:01 +0000
Message-ID: <80719.rc389361795@nixpkgs.nixlore.dev>
In-Reply-To: <80719.rc382839305@nixpkgs.nixlore.dev>
References: <80719@nixpkgs.nixlore.dev> <80719.rc382839305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80719#discussion_r389361795
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/potassco/clingcon.nix b/pkgs/applications/science/logic/potassco/clingcon.nix
> @@ -0,0 +1,39 @@
> [...]
> +    find ./ -type f -exec sed -i 's/<xlocale.h>/<locale.h>/g' {} \;
> +  '';
> +
> +  nativeBuildInputs = [ cmake bison re2c ];
> +
> +  cmakeFlags = [
> +    "-DCLINGCON_MANAGE_RPATH=ON"
> +    "-DCLINGO_BUILD_WITH_PYTHON=OFF"

Makes sense, mark this and https://github.com/NixOS/nixpkgs/pull/80719/files#r382840015 as resolved.
