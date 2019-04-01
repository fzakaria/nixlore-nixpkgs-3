From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcur2png: init at 0.7.1
Date: Mon, 01 Apr 2019 01:47:12 +0000
Message-ID: <58564.rc270698821@nixpkgs.nixlore.dev>
In-Reply-To: <58564.rc270685364@nixpkgs.nixlore.dev>
References: <58564@nixpkgs.nixlore.dev> <58564.rc270685364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58564#discussion_r270698821
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/xcur2png/default.nix b/pkgs/tools/graphics/xcur2png/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  nativeBuildInputs = [
> +    pkgconfig
> +  ];
> +
> +  buildInputs = [
> +    libpng
> +    xorg.libXcursor
> +    xorg.libXrender

Ahh, `libXrender` propagates 
```
xorg.xorgproto
xorg.libX11
```

If you add those and drop `libXrender` I think we should be good.
