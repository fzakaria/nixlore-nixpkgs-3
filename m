From: "mucaho" <mucaho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clingcon: init at 3.3.0
Date: Sun, 08 Mar 2020 11:30:59 +0000
Message-ID: <80719.rc389360166@nixpkgs.nixlore.dev>
In-Reply-To: <80719.rc382839305@nixpkgs.nixlore.dev>
References: <80719@nixpkgs.nixlore.dev> <80719.rc382839305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80719#discussion_r389360166
X-GitHub-Login: mucaho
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

Seems like [clingcon's next version](https://github.com/potassco/clingcon/blob/wip/CHANGES.md) will drop support for lua and python bindings. Maybe it's not worth the effort, as @7c6f434c suggests, to add it now.
