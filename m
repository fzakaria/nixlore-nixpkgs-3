From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gscrabble: init at unstable-2019-03-11
Date: Mon, 25 Mar 2019 23:21:05 +0000
Message-ID: <44505.rc268892236@nixpkgs.nixlore.dev>
In-Reply-To: <44505.patch.0e893ff3d55e@nixpkgs.nixlore.dev>
References: <44505@nixpkgs.nixlore.dev> <44505.patch.0e893ff3d55e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44505#discussion_r268892236
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/gscrabble/default.nix b/pkgs/games/gscrabble/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  nativeBuildInputs = [ 
> +    python3
> +    gobjectIntrospection # populate GI_TYPELIB_PATH
> +    wrapGAppsHook
> +   ];
> +
> +  propagatedBuildInputs = with python3.pkgs; [
> +    gtk3

`gtk3` should not need to be propagated. It is just a regular library that will be picked up by `wrapGAppsHook`. `propagatedBuildInputs` are really only useful if you want something to propagate, or for Python libraries until `buildPythonPackages` gets a better dependency handling.
