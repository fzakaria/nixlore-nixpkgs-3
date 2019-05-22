From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plata-theme: 0.7.6 -> 0.8.0
Date: Wed, 22 May 2019 16:57:48 +0000
Message-ID: <61844.rc286591524@nixpkgs.nixlore.dev>
In-Reply-To: <61844.rc286398365@nixpkgs.nixlore.dev>
References: <61844@nixpkgs.nixlore.dev> <61844.rc286398365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61844#discussion_r286591524
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/plata/default.nix b/pkgs/data/themes/plata/default.nix
> @@ -37,7 +42,9 @@ stdenv.mkDerivation rec {
>      inkscape
>      libxml2
>      gnome2.glib.dev
> -  ];
> +  ]
> +  ++ stdenv.lib.optional parallelSupport parallel

I was blindly adding support for all Makefile flags. This probably doesn't make sense, so I went ahead and reverted back to the previous setup which just always enables parallel builds.
