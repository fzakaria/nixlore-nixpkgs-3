From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] glimpse: init at 0.1.2
Date: Sat, 11 Apr 2020 22:05:31 +0000
Message-ID: <81563.rc407115928@nixpkgs.nixlore.dev>
In-Reply-To: <81563.patch.5c581ac9888a@nixpkgs.nixlore.dev>
References: <81563@nixpkgs.nixlore.dev> <81563.patch.5c581ac9888a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81563#discussion_r407115928
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/glimpse/default.nix b/pkgs/applications/graphics/glimpse/default.nix
> @@ -0,0 +1,177 @@
> [...]
> +  # on Darwin,
> +  # test-eevl.c:64:36: error: initializer element is not a compile-time constant
> +  doCheck = !stdenv.isDarwin;
> +
> +  enableParallelBuilding = true;
> +
> +  meta = with lib; {
> +    description = "Fork of the GNU Image Manipulation Program";

```suggestion
    description = "aN OPEN SOURCE IMAGE EDITOR BASED ON THE gnu iMAGE mANIPULATION pROGRAM";
    longDescription = ''
      Glimpse is an open source image editor based on the GNU Image Manipulation Program. The goal is to experiment with new ideas and expand the use of free software.
    '';
```

maybe?
