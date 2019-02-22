From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wmfs: init at 201902
Date: Fri, 22 Feb 2019 20:21:12 +0000
Message-ID: <56132.rc259497292@nixpkgs.nixlore.dev>
In-Reply-To: <56132.patch.cd8a8bab4b70@nixpkgs.nixlore.dev>
References: <56132@nixpkgs.nixlore.dev> <56132.patch.cd8a8bab4b70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56132#discussion_r259497292
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/wmfs/default.nix b/pkgs/applications/window-managers/wmfs/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  # XFT doesn't quite work for some reason
> +  configurePhase = ''
> +    ./configure \
> +    --without-xft \
> +    --prefix $out \
> +    --xdg-config-dir $out/etc \
> +    --man-prefix $out/share
> +  '';

you can probably replace by
```
configureFlags = [ "--without-xft" "--xdg-config-dir=${placeholder "out"}" "--man-prefix=${placeholder "out"}/share" ];
```
Then overrides can use preConfigure and postConfigure.
