From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aminal: init at 0.7.4
Date: Wed, 28 Nov 2018 19:18:01 +0000
Message-ID: <51163.rc237224377@nixpkgs.nixlore.dev>
In-Reply-To: <51163.patch.9ba423b09a24@nixpkgs.nixlore.dev>
References: <51163@nixpkgs.nixlore.dev> <51163.patch.9ba423b09a24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51163#discussion_r237224377
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/aminal/default.nix b/pkgs/applications/misc/aminal/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +      xorg.libX11
> +      xorg.libXcursor
> +      xorg.libXi
> +      xorg.libXinerama
> +      xorg.libXrandr
> +      xorg.libXxf86vm
> +    ] ++ lib.optionals stdenv.isDarwin [
> +      darwin.apple_sdk.frameworks.Carbon

Inputs should be passed in directly as arguments, instead of referencing them through arbitrary attribute sets.
