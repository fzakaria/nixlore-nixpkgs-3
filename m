From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] screenkey: init at 0.9
Date: Mon, 12 Feb 2018 16:05:07 +0000
Message-ID: <34167.rc167601652@nixpkgs.nixlore.dev>
In-Reply-To: <34167.patch.d1fbbb09bf52@nixpkgs.nixlore.dev>
References: <34167@nixpkgs.nixlore.dev> <34167.patch.d1fbbb09bf52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34167#discussion_r167601652
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/screenkey/default.nix b/pkgs/applications/video/screenkey/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +      inherit libX11 libXtst;
> +    })
> +  ];
> +
> +  nativeBuildInputs = [
> +    distutils_extra
> +    setuptools-git
> +    intltool

Adding `wrapGAppsHook` in `nativeBuildInputs` and `defaultIconTheme`, `hicolor_icon_theme` in `buildInputs` should provide icons regardless of the desktop environments. The other pull request for screenkey seems to do something similar: https://github.com/NixOS/nixpkgs/pull/34898
