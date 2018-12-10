From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulkan-validation-layers: 1.1.82.0 -> 1.1.85.0
Date: Mon, 10 Dec 2018 15:33:43 +0000
Message-ID: <51672.rc240257871@nixpkgs.nixlore.dev>
In-Reply-To: <51672.patch.6492af66e1b2@nixpkgs.nixlore.dev>
References: <51672@nixpkgs.nixlore.dev> <51672.patch.6492af66e1b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51672#discussion_r240257871
X-GitHub-Login: alyssais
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

```suggestion
   name = "spirv-tools-${version}-unstable";
```

(same goes for glslang)

> If a package is not a release but a commit from a repository, then the version part of the name must be the date of that (fetched) commit. The date must be in "`YYYY-MM-DD`" format. **Also append "`unstable`" to the name - e.g., "`pkgname-unstable-2014-09-23`".**

https://nixos.org/nixpkgs/manual/#sec-package-naming
