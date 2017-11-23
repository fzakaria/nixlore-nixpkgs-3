From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ricty: init at 4.1.0
Date: Thu, 23 Nov 2017 13:26:14 +0000
Message-ID: <31967.rc152800137@nixpkgs.nixlore.dev>
In-Reply-To: <31967.rc152799915@nixpkgs.nixlore.dev>
References: <31967@nixpkgs.nixlore.dev> <31967.rc152799915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31967#discussion_r152800137
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/ricty/default.nix b/pkgs/data/fonts/ricty/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  patchPhase = ''
> +    sed -i 's/fonts_directories=".*"/fonts_directories="$inconsolata $migu"/' ricty_generator.sh
> +  '';
> +
> +  buildInputs = [ google-fonts migu fontforge which ];
> +
> +  buildPhase = ''
> +    inconsolata=${google-fonts} migu=${migu} ./ricty_generator.sh auto

After all this is only a performance optimization for large font packages.
