From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gscrabble: init at unstable-2019-03-11
Date: Sun, 05 Aug 2018 21:04:03 +0000
Message-ID: <44505.rc207748363@nixpkgs.nixlore.dev>
In-Reply-To: <44505.patch.0e893ff3d55e@nixpkgs.nixlore.dev>
References: <44505@nixpkgs.nixlore.dev> <44505.patch.0e893ff3d55e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44505#discussion_r207748363
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/gscrabble/default.nix b/pkgs/games/gscrabble/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +  propagatedBuildInputs = with python3Packages; [
> +    gtk3
> +    gst-python
> +    pygobject3
> +  ];
> +
> +  propagatedUserEnvPkgs = [

You should rely on `wrapGAppsHook` picking it up from `buildInputs`. `propagatedUserEnvPkgs` is an ugly hack that will hopefully get removed soon.
