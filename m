From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minigalaxy: init at 0.9.4
Date: Sat, 11 Jul 2020 21:40:34 +0000
Message-ID: <85658.rc453237846@nixpkgs.nixlore.dev>
In-Reply-To: <85658.patch.8418732f2920@nixpkgs.nixlore.dev>
References: <85658@nixpkgs.nixlore.dev> <85658.patch.8418732f2920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85658#discussion_r453237846
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/minigalaxy/default.nix b/pkgs/applications/misc/minigalaxy/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  };
> +
> +  # Don't test to avoid error
> +  doCheck = false;
> +
> +  buildInputs = [ glib-networking gobject-introspection gtk3 setuptools ];
> +  nativeBuildInputs = [ gettext wrapGAppsHook ];
> +  propagatedBuildInputs = [ docutils pygobject3 requests steam-run webkitgtk ];

- `propagatedBuildInputs` adds all subdependencies to binary path, which is not needed, so replace with `pythonPath`
- add more required and optional depencies
```suggestion
  pythonPath = [ docutils pygobject3 requests steam-run webkitgtk
    unzip xdg_utils scummvm dosbox wine
  ];
```
