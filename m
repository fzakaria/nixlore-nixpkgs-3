From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] contrast: init at 0.0.2
Date: Wed, 18 Sep 2019 18:59:14 +0000
Message-ID: <69030.rc325841615@nixpkgs.nixlore.dev>
In-Reply-To: <69030.patch.55191b67a8b5@nixpkgs.nixlore.dev>
References: <69030@nixpkgs.nixlore.dev> <69030.patch.55191b67a8b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69030#discussion_r325841615
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/accessibility/contrast/default.nix b/pkgs/applications/accessibility/contrast/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +  buildInputs = [
> +    cairo
> +    dbus
> +    glib
> +    gtk3
> +    libhandy
> +    pango
> +  ];

Consider adding `hicolor-icon-theme` for the setup-hook?  Naturally I only discovered the problem because I had a /different/ package in my profile that also should have `hicolor-icon-theme` added :grin:
