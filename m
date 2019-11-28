From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/73] feat: add cinnamon
Date: Thu, 28 Nov 2019 19:05:40 +0000
Message-ID: <74242.rc351907720@nixpkgs.nixlore.dev>
In-Reply-To: <74242.rc351906956@nixpkgs.nixlore.dev>
References: <74242@nixpkgs.nixlore.dev> <74242.rc351906956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74242#discussion_r351907720
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/cinnamon/cinnamon-menus/default.nix b/pkgs/desktops/cinnamon/cinnamon-menus/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    owner = "linuxmint";
> +    repo = "${pname}";
> +    rev = "${version}";
> +    sha256 = "0q4qj28swi2y93fj7pfil68l2cf9gmhbk6jmr8d70l54xf7sigsh";
> +  };
> +
> +  buildInputs = [ glib gobjectIntrospection pkgconfig ];
> +  nativeBuildInputs = [ meson ninja wrapGAppsHook cmake ];

You should also set the following meson flags
```
mesonFlags = [
  "enable_debug=false"
  "deprecated_warnings=false"
];
```

The deprecated warnings are going to probably cause issues in nixpkgs.
