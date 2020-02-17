From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] drawing: init at 0.4.10
Date: Mon, 17 Feb 2020 00:25:31 +0000
Message-ID: <79876.rc379947853@nixpkgs.nixlore.dev>
In-Reply-To: <79876.patch.e3c109223233@nixpkgs.nixlore.dev>
References: <79876@nixpkgs.nixlore.dev> <79876.patch.e3c109223233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79876#discussion_r379947853
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/drawing/default.nix b/pkgs/applications/graphics/drawing/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +    gettext
> +    glib
> +    python3Packages.wrapPython
> +  ];
> +
> +  buildInputs = [
> +    file
> +    desktop-file-utils

this is a nativeBuildInput, that's because it's used for desktop file validation
* https://github.com/maoschanz/drawing/blob/100f5e7d491541f41db8e3b89405d97770e2f3aa/data/meson.build#L10

not needed at runtime
