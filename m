From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clingcon: init at 3.3.0
Date: Fri, 21 Feb 2020 22:37:20 +0000
Message-ID: <80719.rc382839305@nixpkgs.nixlore.dev>
In-Reply-To: <80719.patch.202c2a8effa5@nixpkgs.nixlore.dev>
References: <80719@nixpkgs.nixlore.dev> <80719.patch.202c2a8effa5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80719#discussion_r382839305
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

These seem like interesting features! Did you try to build it with them? If you did, it's common in Nixpkgs to add an argument to a `callPackage` such as `luaSupport` or `pythonSupport`. Try to get a hint of how it is done by looking at (e.g) https://github.com/NixOS/nixpkgs/blob/1ddb140d95c6a1ab914f1d9f3d5169b12074c333/pkgs/tools/security/sequoia/default.nix

There are other good or better examples out there, you can `git grep pythonSupport` or `git grep `enablePython` if you'd like to get more inspiration.
