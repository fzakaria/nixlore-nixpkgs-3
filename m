From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clementine: add gst_plugins to buildInputs so setup hooks work
Date: Fri, 22 Jun 2018 01:54:37 +0000
Message-ID: <42314.rc197322173@nixpkgs.nixlore.dev>
In-Reply-To: <42314.rc197136016@nixpkgs.nixlore.dev>
References: <42314@nixpkgs.nixlore.dev> <42314.rc197136016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42314#discussion_r197322173
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/clementine/default.nix b/pkgs/applications/audio/clementine/default.nix
> @@ -72,7 +72,8 @@ let
>      name = "clementine-free-${version}";
>      inherit src patches nativeBuildInputs postPatch;
>  
> -    buildInputs = buildInputs ++ [ makeWrapper ];
> +    # gst_plugins needed for setup-hooks
> +    buildInputs = buildInputs ++ [ makeWrapper gst_plugins ];

No, the unfree derivation only builds the spotify blob, it doesn't rebuild the entire app.  See [line 109](https://github.com/NixOS/nixpkgs/pull/42314/files/6fcee4e1dde50336a7f1874dc63ec8e52b6254d9#diff-89f3ebf76e2a92d9e25c73c53cc06b55R109).

I've confirmed that this fixes the issue in `clementineUnfree` as well.
