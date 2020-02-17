From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] drawing: init at 0.4.10
Date: Mon, 17 Feb 2020 00:22:35 +0000
Message-ID: <79876.rc379947582@nixpkgs.nixlore.dev>
In-Reply-To: <79876.patch.e3c109223233@nixpkgs.nixlore.dev>
References: <79876@nixpkgs.nixlore.dev> <79876.patch.e3c109223233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79876#discussion_r379947582
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/drawing/default.nix b/pkgs/applications/graphics/drawing/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +    python3
> +    gtk3
> +    gettext
> +    glib
> +    python3Packages.wrapPython
> +  ];
> +
> +  buildInputs = [

you're missing
* gdk-pixbuf https://github.com/maoschanz/drawing/blob/eb2397bccac38c8d671d33a66a8bcc8de5352927/src/tools/utilities_overlay.py#L19
* pango https://github.com/maoschanz/drawing/blob/eb14358b7ff60680ec72d7f172724d1fe88264f2/src/image.py#L19

It's also not good that the meson build system doesn't do `dependency` for anything, or check for the required python3 modules.
