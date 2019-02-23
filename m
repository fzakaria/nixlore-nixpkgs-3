From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wmfs: init at 201902
Date: Sat, 23 Feb 2019 21:46:20 +0000
Message-ID: <56132.rc259594319@nixpkgs.nixlore.dev>
In-Reply-To: <56132.rc259497292@nixpkgs.nixlore.dev>
References: <56132@nixpkgs.nixlore.dev> <56132.rc259497292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56132#discussion_r259594319
X-GitHub-Login: balsoft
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

Oh, that makes perfect sense actually. I'm going to do that, thanks.
