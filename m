From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] renderdoc: 0.91 -> 1.0
Date: Sun, 08 Jul 2018 00:49:09 +0000
Message-ID: <43159.rc200826457@nixpkgs.nixlore.dev>
In-Reply-To: <43159.patch.a50486f063a3@nixpkgs.nixlore.dev>
References: <43159@nixpkgs.nixlore.dev> <43159.patch.a50486f063a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43159#discussion_r200826457
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/renderdoc/default.nix b/pkgs/applications/graphics/renderdoc/default.nix
> @@ -1,74 +1,60 @@
> [...]
> +      rev = "renderdoc-modified-5";
> +      sha256 = "0ihrxbx56p5wn589fbbsns93fp91sypqdzfxdy7l7v9sf69a41mw";
>      };
> -
> -    nativeBuildInputs = [ autoreconfHook pcre ];
> -
> -    autoreconfPhase = ''
> +    phases = ["unpackPhase" "patchAndMove"];

Setting phases directly considered harmful, you could use `patchPhase` for the shebangs and `installPhase` for the tar.
