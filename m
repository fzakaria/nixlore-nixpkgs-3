From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] la-capitaine-icon-theme: init at 0.6.1
Date: Thu, 21 Mar 2019 18:06:21 +0000
Message-ID: <58064.rc267890559@nixpkgs.nixlore.dev>
In-Reply-To: <58064.patch.1cce9969fe97@nixpkgs.nixlore.dev>
References: <58064@nixpkgs.nixlore.dev> <58064.patch.1cce9969fe97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58064#discussion_r267890559
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/la-capitaine-icon-theme/default.nix b/pkgs/data/icons/la-capitaine-icon-theme/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    rm configure
> +  '';
> +
> +  installPhase = ''
> +     mkdir -p $out/share/icons/la-capitaine-icon-theme
> +     mv ./* $out/share/icons/la-capitaine-icon-theme
> +  '';
> +

```suggestion

  postInstall = ''
    gtk-update-icon-cache $out/share/icons/la-capitaine-icon-theme
  '';

```

We need to generate the icon cache.
You need to also add `gtk3` as a `nativeBuildInputs`.
