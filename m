From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hover: init at 0.43.0
Date: Fri, 14 Feb 2020 22:25:10 +0000
Message-ID: <80075.rc379672373@nixpkgs.nixlore.dev>
In-Reply-To: <80075.patch.9b2b4afeafbd@nixpkgs.nixlore.dev>
References: <80075@nixpkgs.nixlore.dev> <80075.patch.9b2b4afeafbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80075#discussion_r379672373
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/hover/default.nix b/pkgs/development/tools/hover/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +                  libXinerama
> +                  libXrandr
> +                  libXxf86vm
> +                  libXi
> +                  libGL
> +                ];
> +
> +  NIX_CFLAGS_COMPILE = "-Wno-error=format-truncation";

```suggestion
  NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isGNU "-Wno-error=format-truncation";
```
darwin build is failing:
```
# runtime/cgo
error: unknown warning option '-Werror=format-truncation' [-Werror,-Wunknown-warning-option]
```
