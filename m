From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bibata-cursors: 0.4.1
Date: Wed, 12 Dec 2018 15:09:46 +0000
Message-ID: <51871.rc241051965@nixpkgs.nixlore.dev>
In-Reply-To: <51871.patch.25d9ce2360b4@nixpkgs.nixlore.dev>
References: <51871@nixpkgs.nixlore.dev> <51871.patch.25d9ce2360b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51871#discussion_r241051965
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/bibata-cursors/default.nix b/pkgs/data/icons/bibata-cursors/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    }
> +  '';
> +
> +  postPatch = ''
> +    patchShebangs .
> +  '';
> +
> +  buildInputs  = [

According to https://github.com/KaizIqbal/Bibata_Cursor#dependencies
`inkscape` and `xcursorgen` should be in `nativeBuildInputs` (needed at build time only)

Upstream also mention a dependency on gnome-themes-standard (= `gnome-themes-extra` in nixpkgs)
