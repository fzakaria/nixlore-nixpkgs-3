From: "notpeelz" <notpeelz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] improve obs-v4l2sink
Date: Wed, 22 Apr 2020 05:59:39 +0000
Message-ID: <85690.rc412692136@nixpkgs.nixlore.dev>
In-Reply-To: <85690.rc412303218@nixpkgs.nixlore.dev>
References: <85690@nixpkgs.nixlore.dev> <85690.rc412303218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85690#discussion_r412692136
X-GitHub-Login: notpeelz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/v4l2sink.nix b/pkgs/applications/video/obs-studio/v4l2sink.nix
> @@ -1,42 +1,49 @@
> [...]
> +    rev = version;
> +    sha256 = "0l4lavaywih5lzwgxcbnvdrxhpvkrmh56li06s3aryikngxwsk3z";
>    };
>  
> -  nativeBuildInputs = [ cmake pkgconfig wrapQtAppsHook ];
> -  buildInputs = [ obs-studio ];
> +  nativeBuildInputs = [ cmake ];
> +  buildInputs = [ qt5.qtbase.dev obs-studio ];

The original derivation builds just fine, so `wrapQtAppsHook` is at least supplying the qt5 libs (I've tested without `libsForQt5.callPackage` in `top-level/all-packages.nix`)

What I'm wondering is whether it would be better to drop the explicit `qt5.qtbase` dependency in favor of `wrapQtAppsHook`.
