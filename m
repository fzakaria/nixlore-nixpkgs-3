From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.bustle: fix building on Hydra
Date: Sun, 26 Jan 2020 21:37:57 +0000
Message-ID: <78559.rc371031243@nixpkgs.nixlore.dev>
In-Reply-To: <78559.patch.25b2c9eafe05@nixpkgs.nixlore.dev>
References: <78559@nixpkgs.nixlore.dev> <78559.patch.25b2c9eafe05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78559#discussion_r371031243
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -602,28 +602,34 @@ self: super: {
> [...]
> +          sha256 = "0v9cvbmrma5jcqcg1narpm1549h0cg8mr6i00qxmq0x6hs04dnwa";
> +        })
> +        (pkgs.fetchpatch {
> +          url = "https://gitlab.freedesktop.org/bustle/bustle/commit/aae6843f51f54679d440fb3813e61355dc8406b9.patch";
> +          sha256 = "1a8hr38hd1gdkqhsy56hyl7njw8ci79iigr81aalkb7hn4ckvh2a";
> +        })
> +      ];
> +      postInstall = ''

does `installPhase = null;` work to use the regular make stuff in `setup.sh`?
