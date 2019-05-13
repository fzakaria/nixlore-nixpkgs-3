From: "lightbulbjim" <lightbulbjim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] infra-arcana: init at unstable-2019-04-22
Date: Mon, 13 May 2019 02:19:28 +0000
Message-ID: <61360.rc283171457@nixpkgs.nixlore.dev>
In-Reply-To: <61360.rc283164428@nixpkgs.nixlore.dev>
References: <61360@nixpkgs.nixlore.dev> <61360.rc283164428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61360#discussion_r283171457
X-GitHub-Login: lightbulbjim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/infra-arcana/default.nix b/pkgs/games/infra-arcana/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +    i=0; for s in 16 32 48 64 128 256; do
> +      iconPath=$out/share/icons/hicolor/$s"x"$s/apps
> +      mkdir -p $iconPath
> +      gm convert -transparent white ../icon/icon.ico\[$i\] \
> +        $iconPath/infra-arcana.png
> +      i=$((i+1))
> +    done
> +

As discussed on IRC I'll submit a patch to include PNG icons to the upstream project. I'll update this PR once done.
