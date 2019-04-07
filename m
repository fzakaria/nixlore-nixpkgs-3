From: "christianbundy" <christianbundy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] add patchwork
Date: Sun, 07 Apr 2019 22:29:37 +0000
Message-ID: <59111.rc272854936@nixpkgs.nixlore.dev>
In-Reply-To: <59111.rc272838444@nixpkgs.nixlore.dev>
References: <59111@nixpkgs.nixlore.dev> <59111.rc272838444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59111#discussion_r272854936
X-GitHub-Login: christianbundy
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

It looks like an error, but `git-ssb` is optional and the error is only being output for debugging. I'll prioritize fixing that debug output so that it's more obvious.
