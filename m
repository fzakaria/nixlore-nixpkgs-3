From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pop-gtk-theme: init at 2019-11-13
Date: Wed, 11 Dec 2019 19:53:49 +0000
Message-ID: <75494.rc356802510@nixpkgs.nixlore.dev>
In-Reply-To: <75494.patch.79850f5df836@nixpkgs.nixlore.dev>
References: <75494@nixpkgs.nixlore.dev> <75494.patch.79850f5df836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75494#discussion_r356802510
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/pop-gtk/default.nix b/pkgs/data/themes/pop-gtk/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +    "DESTDIR=${placeholder "out"}"
> +    "BASE_DIR=/share/themes"
> +  ];
> +
> +  preBuild = ''
> +    export HOME="$NIX_BUILD_ROOT"
> +
> +    patchShebangs .

It is better to patch specific files, so that we underpatch rather than overpatch. The former will break the build, while the latter will fail silently.
