From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Gnome-latex: init at 3.28.1
Date: Thu, 21 Jun 2018 11:46:50 +0000
Message-ID: <42325.rc197103431@nixpkgs.nixlore.dev>
In-Reply-To: <42325.patch.6f831a7ab486@nixpkgs.nixlore.dev>
References: <42325@nixpkgs.nixlore.dev> <42325.patch.6f831a7ab486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42325#discussion_r197103431
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tepl/default.nix b/pkgs/development/libraries/tepl/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    amtk
> +  ];
> +
> +  configurePhase = ''
> +    mkdir -p $out
> +    ./autogen.sh --prefix=$out --disable-Werror
> +  '';
> +

Could you also add updateScripts as per https://github.com/NixOS/nixpkgs/issues/36150
