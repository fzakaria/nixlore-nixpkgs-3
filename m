From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.mate-tweak: init at 20.10.0
Date: Sun, 26 Apr 2020 18:24:13 +0000
Message-ID: <85955.rc415369835@nixpkgs.nixlore.dev>
In-Reply-To: <85955.patch.85ce8025883e@nixpkgs.nixlore.dev>
References: <85955@nixpkgs.nixlore.dev> <85955.patch.85ce8025883e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85955#discussion_r415369835
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/mate/mate-tweak/default.nix b/pkgs/desktops/mate/mate-tweak/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +  nativeBuildInputs = [
> +    wrapGAppsHook
> +    intltool
> +    python3Packages.distutils_extra
> +    gobject-introspection
> +  ];
> +
> +  buildInputs = [

we need to add `gdk-pixbuf`

https://github.com/ubuntu-mate/mate-tweak/blob/927b2ede5ec2042238f6da229e60a14ee7c124cf/mate-tweak#L46
