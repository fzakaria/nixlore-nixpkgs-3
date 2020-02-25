From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clingcon: init at 3.3.0
Date: Tue, 25 Feb 2020 21:33:29 +0000
Message-ID: <80719.rc384139050@nixpkgs.nixlore.dev>
In-Reply-To: <80719.rc382836826@nixpkgs.nixlore.dev>
References: <80719@nixpkgs.nixlore.dev> <80719.rc382836826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80719#discussion_r384139050
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/potassco/clingcon.nix b/pkgs/applications/science/logic/potassco/clingcon.nix
> @@ -0,0 +1,39 @@
> [...]
> +  cmakeFlags = [
> +    "-DCLINGCON_MANAGE_RPATH=ON"
> +    "-DCLINGO_BUILD_WITH_PYTHON=OFF"
> +    "-DCLINGO_BUILD_WITH_LUA=OFF"
> +  ];
> +
> +  meta = {
> +    inherit version;

I guess this is following what I did for `clingo` because the non-`meta` `version` attribute gets handled in a pretty messy way and the auto-updater script is easier to write if the version is provided in a clean place.

Of course this makes less sense when `rev` in the `src` is not version-derived anyway.
