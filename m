From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] charles: init at 4.2.6
Date: Sat, 14 Jul 2018 04:25:26 +0000
Message-ID: <43502.rc202505475@nixpkgs.nixlore.dev>
In-Reply-To: <43502.patch.d21216076254@nixpkgs.nixlore.dev>
References: <43502@nixpkgs.nixlore.dev> <43502.patch.d21216076254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43502#discussion_r202505475
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/charles/default.nix b/pkgs/applications/networking/charles/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +    EOF
> +
> +    chmod +x $out/bin/charles
> +
> +    mkdir -p $out/share/applications
> +    ln -s ${desktopItem}/share/applications/* $out/share/applications/
> +
> +    for dim in 16x16 32x32 64x64 128x128 256x256 512x512; do

Why not something like:
```sh
for dim in icon/*; do
  dim=$(basename $dim)
done
```

Then we don't have to track resolutions in the nix expression.
