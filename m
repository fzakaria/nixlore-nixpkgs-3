From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinnamon.cinnamon-control-center: init at 4.4.0
Date: Fri, 24 Jan 2020 20:33:24 +0000
Message-ID: <78328.rc370830066@nixpkgs.nixlore.dev>
In-Reply-To: <78328.patch.741b28440882@nixpkgs.nixlore.dev>
References: <78328@nixpkgs.nixlore.dev> <78328.patch.741b28440882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78328#discussion_r370830066
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/cinnamon/cinnamon-control-center/default.nix b/pkgs/desktops/cinnamon/cinnamon-control-center/default.nix
> @@ -0,0 +1,122 @@
> [...]
> +  hackyDatetimeBackward = ''
> +    mkdir -p $out/share/cinnamon-control-center/
> +    ln -s $PWD/panels/datetime $out/share/cinnamon-control-center/
> +  '';
> +
> +  undoHackyDatetimeBackward = ''
> +    rm -rfv $out
> +  '';

Can you move these into `preBuild` and `preInstall`?
