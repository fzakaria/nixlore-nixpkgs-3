From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qtpbfimageplugin: init at 1.4
Date: Wed, 26 Jun 2019 23:38:27 +0000
Message-ID: <63506.rc297907344@nixpkgs.nixlore.dev>
In-Reply-To: <63506.patch.2c6ba83aa039@nixpkgs.nixlore.dev>
References: <63506@nixpkgs.nixlore.dev> <63506.patch.2c6ba83aa039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63506#discussion_r297907344
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qtpbfimageplugin/default.nix b/pkgs/development/libraries/qtpbfimageplugin/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +      QtPBFImagePlugin is a Qt image plugin that enables applications capable of
> +      displaying raster MBTiles maps or raster XYZ online maps to also display PBF
> +      vector tiles without (almost) any application modifications.
> +    '';
> +    homepage = https://github.com/tumic0/QtPBFImagePlugin;
> +    license = licenses.lgpl3;
> +    maintainers = [ maintainers.sikmir ];
> +    platforms = platforms.linux;

```suggestion
    platforms = platforms.unix;
```

Darwin is supported https://github.com/tumic0/QtPBFImagePlugin/blob/master/.travis.yml#L6
