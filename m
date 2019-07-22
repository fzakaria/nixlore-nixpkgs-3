From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fxlinuxprintutil: init at 1.1.1-1
Date: Mon, 22 Jul 2019 07:37:29 +0000
Message-ID: <65250.rc305708095@nixpkgs.nixlore.dev>
In-Reply-To: <65250.r264642603@nixpkgs.nixlore.dev>
References: <65250@nixpkgs.nixlore.dev> <65250.r264642603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65250#discussion_r305708095
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/fxlinuxprintutil/default.nix b/pkgs/misc/cups/drivers/fxlinuxprintutil/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  dontBuild = true;
> +
> +  installPhase = ''
> +    mkdir -p $out
> +    mv usr/bin $out
> +    mv usr/lib $out
> +
> +    substituteInPlace $out/bin/fxlocalechk.tcl --subst-var-by libX11 "${xorg.libX11}"

we can do a really nice thing in patches that I personally think is much cleaner
```
patches = [
  (substituteAll { 
    src = ./fxlocalechk.tcl.patch;
    inherit (xorg) libX11;
  })
];

```
