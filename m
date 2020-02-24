From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Cozette: Init at 1.5.1
Date: Mon, 24 Feb 2020 17:25:33 +0000
Message-ID: <80913.rc383405156@nixpkgs.nixlore.dev>
In-Reply-To: <80913.patch.bad546f87294@nixpkgs.nixlore.dev>
References: <80913@nixpkgs.nixlore.dev> <80913.patch.bad546f87294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80913#discussion_r383405156
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/cozette/default.nix b/pkgs/data/fonts/cozette/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +    cp -a *.otb $out/share/fonts/misc/
> +
> +    mkfontdir "$out/share/fonts/misc"
> +    mkfontscale "$out/share/fonts/truetype"
> +    mkfontscale "$out/share/fonts/opentype"
> +  '';
> +
> +  outputs = [ "out" ];

Not that this really matters, but if you don't specify any `outputs`, it defaults to `out`.
