From: "bricewge" <bricewge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] add patchwork
Date: Sun, 07 Apr 2019 15:01:50 +0000
Message-ID: <59111.rc272838444@nixpkgs.nixlore.dev>
In-Reply-To: <59111.patch.6600f3a89b1b@nixpkgs.nixlore.dev>
References: <59111@nixpkgs.nixlore.dev> <59111.patch.6600f3a89b1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59111#discussion_r272838444
X-GitHub-Login: bricewge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/social/patchwork/default.nix b/pkgs/applications/social/patchwork/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  src = fetchurl {
> +    url = "https://github.com/ssbc/patchwork/releases/download/v${version}/Patchwork-${version}-linux-x86_64.AppImage";
> +    sha256 = "1d2rq6l2mbi6bqv8321ps5bi9n8aqriwv7agc2zvgylm0cxyc4cq";
> +  };
> +
> +  nativeBuildInputs = [ wrapGAppsHook ];
> +  buildInputs = [ appimage-run gtk3 gsettings-desktop-schemas gobject-introspection ];

From your log I think you are missing `git-ssb` from `nodePackages`.
