From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] drawing: init at 0.4.10
Date: Thu, 20 Feb 2020 00:24:24 +0000
Message-ID: <79876.rc381624088@nixpkgs.nixlore.dev>
In-Reply-To: <79876.rc379947582@nixpkgs.nixlore.dev>
References: <79876@nixpkgs.nixlore.dev> <79876.rc379947582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79876#discussion_r381624088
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

It seems you removed `glib` from here, which it for sure needs, but also added `gdk-pixbuf` and `pango` to nativeBuildInputs as well. This comment was just for buildInputs, because that's where the runtime dependencies go.
