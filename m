From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Gnome 3.32
Date: Fri, 08 Mar 2019 18:55:24 +0000
Message-ID: <57027.rc263889898@nixpkgs.nixlore.dev>
In-Reply-To: <57027.patch.902d38e9b347@nixpkgs.nixlore.dev>
References: <57027@nixpkgs.nixlore.dev> <57027.patch.902d38e9b347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57027#discussion_r263889898
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pango/default.nix b/pkgs/development/libraries/pango/default.nix
> @@ -1,30 +1,48 @@
> [...]
> +    harfbuzz fribidi
> +  ] ++ optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks; [
>      Carbon
>      CoreGraphics
>      CoreText
>    ]);
> -  propagatedBuildInputs = [ cairo harfbuzz libXft libintl fribidi ];
> +  propagatedBuildInputs = [ cairo glib libXft libintl ];

I moved harfbuzz and fribidi out of propogatedBuildInputs as they're private dependencies according to the .pc files. Picked a patch which includes gobject-2.0 as a required dependency and added `glib` accordingly.
