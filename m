From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clementine: add gst_plugins to buildInputs so setup hooks work
Date: Thu, 21 Jun 2018 13:39:24 +0000
Message-ID: <42314.rc197136016@nixpkgs.nixlore.dev>
In-Reply-To: <42314.patch.6fcee4e1dde5@nixpkgs.nixlore.dev>
References: <42314@nixpkgs.nixlore.dev> <42314.patch.6fcee4e1dde5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42314#discussion_r197136016
X-GitHub-Login: Ma27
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

shouldn't this be in the `buildInputs` array defined in the `let` block? Now `gst_plugins` is only used in the free derivation, but not in the unfree one
