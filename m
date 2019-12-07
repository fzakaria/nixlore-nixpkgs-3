From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cinnamon.xapps: init at 1.6.8
Date: Sat, 07 Dec 2019 08:53:22 +0000
Message-ID: <75138.rc355109785@nixpkgs.nixlore.dev>
In-Reply-To: <75138.patch.632c4f2c9ba1@nixpkgs.nixlore.dev>
References: <75138@nixpkgs.nixlore.dev> <75138.patch.632c4f2c9ba1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75138#discussion_r355109785
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/cinnamon/xapps/default.nix b/pkgs/desktops/cinnamon/xapps/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    "-Dpy-overrides-dir=${placeholder "out"}/${python3.sitePackages}/gi/overrides"
> +  ];
> +
> +  preBuild = ''
> +    chmod +x /build/source/libxapp/g-codegen.py
> +    patchShebangs /build/source/libxapp/g-codegen.py
> +    pwd
> +    '';

why patch this after the fact? (could be done in postPatch?)
* https://github.com/linuxmint/xapps/blob/31133349e33260659e76c83f6edae57c38b0dc2b/libxapp/g-codegen.py
