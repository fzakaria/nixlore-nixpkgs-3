From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulkan-validation-layers: 1.1.82.0 -> 1.1.85.0
Date: Mon, 10 Dec 2018 19:41:03 +0000
Message-ID: <51672.rc240352385@nixpkgs.nixlore.dev>
In-Reply-To: <51672.rc240257871@nixpkgs.nixlore.dev>
References: <51672@nixpkgs.nixlore.dev> <51672.rc240257871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51672#discussion_r240352385
X-GitHub-Login: Ralith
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

I don't have a strong opinion here; vulkan tools/validation layers selecting a specific glslang certainly seems like a declaration that it's stable enough for their purposes, but e.g. shaderc uses entirely different commits, and there doesn't seem to be any pretense of a conventional stability guarantee.
