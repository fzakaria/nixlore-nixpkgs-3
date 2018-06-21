From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Gnome-latex: init at 3.28.1
Date: Thu, 21 Jun 2018 11:37:41 +0000
Message-ID: <42325.rc197101202@nixpkgs.nixlore.dev>
In-Reply-To: <42325.patch.6f831a7ab486@nixpkgs.nixlore.dev>
References: <42325@nixpkgs.nixlore.dev> <42325.patch.6f831a7ab486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42325#discussion_r197101202
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/amtk/default.nix b/pkgs/development/libraries/amtk/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    pkgconfig
> +    libtool
> +    gnome3.gtk.dev
> +  ];
> +
> +  configurePhase = ''
> +    mkdir -p $out
> +    ./autogen.sh --prefix=$out

Usually, you would use `preConfigure = ''NOCONFIGURE=1 ./autogen.sh'';` and let the generic builder take care of the rest.
