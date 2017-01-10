From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh-autosuggestions: init at 0.3.3
Date: Tue, 10 Jan 2017 23:56:44 +0000
Message-ID: <21792.rc95485540@nixpkgs.nixlore.dev>
In-Reply-To: <21792.patch.7c62e126ec52@nixpkgs.nixlore.dev>
References: <21792@nixpkgs.nixlore.dev> <21792.patch.7c62e126ec52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21792#discussion_r95485540
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh-autosuggestions/default.nix b/pkgs/shells/zsh-autosuggestions/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  src = fetchurl {
> +    url = "https://github.com/zsh-users/${pkgName}/archive/v${version}.tar.gz";
> +    sha256 = "1d1fjvkzdkrrqrx077lgip0gzdfc41s3n054qmcvlbvvwgbg0c9q";
> +  };
> +
> +  buildInputs = [ zsh ];
> +
> +  buildPhase = "";

buildPhases = [ "unpackPhase" "installPhase" ]; instead of empty buildPhase.
