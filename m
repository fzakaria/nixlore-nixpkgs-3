From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gscrabble: init at unstable-2019-03-11
Date: Sun, 05 Aug 2018 21:07:26 +0000
Message-ID: <44505.rc207748446@nixpkgs.nixlore.dev>
In-Reply-To: <44505.patch.0e893ff3d55e@nixpkgs.nixlore.dev>
References: <44505@nixpkgs.nixlore.dev> <44505.patch.0e893ff3d55e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44505#discussion_r207748446
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/gscrabble/default.nix b/pkgs/games/gscrabble/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  ];
> +
> +  propagatedUserEnvPkgs = [
> +    gnome3.gnome-icon-theme-symbolic
> +    hicolor-icon-theme
> +  ];
> +
> +  makeWrapperArgs = "--prefix PYTHONPATH : $out/share/GScrabble/modules";

You should extend `gappsWrapperArgs` in `preFixup`.
