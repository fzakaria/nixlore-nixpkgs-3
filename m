From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coyim: init at 0.3.7_1
Date: Sun, 23 Apr 2017 12:02:17 +0000
Message-ID: <25093.rc112832067@nixpkgs.nixlore.dev>
In-Reply-To: <25093.patch.8fba1abeb68e@nixpkgs.nixlore.dev>
References: <25093@nixpkgs.nixlore.dev> <25093.patch.8fba1abeb68e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25093#discussion_r112832067
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/coyim/default.nix b/pkgs/applications/networking/instant-messengers/coyim/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "twstrike";
> +    repo = "coyim";
> +    rev = "df2c52fe865d38fa27e8a7af1d87612e8c048805";
> +    sha256 = "1sna1n9dz1crws6cb1yjhy2kznbngjlbiw2diycshvbfigf7y7xl";
> +  };
> +
> +  nativeBuildInputs = [ pkgconfig glib cairo gdk_pixbuf gnome3.gtk ];

wrapGAppsHook in buildInputs is almost always beneficial for gtk apps.
