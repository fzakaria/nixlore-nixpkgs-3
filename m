From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulkan-validation-layers: 1.1.82.0 -> 1.1.85.0
Date: Mon, 10 Dec 2018 15:52:48 +0000
Message-ID: <51672.rc240266449@nixpkgs.nixlore.dev>
In-Reply-To: <51672.rc240257871@nixpkgs.nixlore.dev>
References: <51672@nixpkgs.nixlore.dev> <51672.rc240257871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51672#discussion_r240266449
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/spirv-tools/default.nix b/pkgs/development/tools/spirv-tools/default.nix
> @@ -7,22 +7,22 @@ spirv_sources = {
> [...]
> +    sha256 = "18530mpa030ckjhn78z9vbfd35l5jgh3mg22ra6k8gw8zx4wjhsl";
>    };
>  };
>  
>  in
>  
>  stdenv.mkDerivation rec {
>    name = "spirv-tools-${version}";

Corollary: we may want to add the `unstable` suffix to a bunch of these packages that flow from the `known_good.json` files. Should we do that in this PR or split it out into a separate task?
