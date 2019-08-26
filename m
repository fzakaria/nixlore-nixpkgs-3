From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] riot-desktop: use yarn2nix-moretea
Date: Mon, 26 Aug 2019 21:52:35 +0000
Message-ID: <67534.rc317814966@nixpkgs.nixlore.dev>
In-Reply-To: <67534.patch.a9ae2c055c58@nixpkgs.nixlore.dev>
References: <67534@nixpkgs.nixlore.dev> <67534.patch.a9ae2c055c58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67534#discussion_r317814966
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/riot/update-riot-desktop.sh b/pkgs/applications/networking/instant-messengers/riot/update-riot-desktop.sh
> @@ -0,0 +1,17 @@
> [...]
> +fi
> +
> +RIOT_WEB_SRC="https://raw.githubusercontent.com/vector-im/riot-web/$1"
> +
> +wget "$RIOT_WEB_SRC/electron_app/package.json" -O riot-desktop-package.json
> +wget "$RIOT_WEB_SRC/electron_app/yarn.lock" -O riot-desktop-yarndeps.lock
> +yarn2nix --lockfile=riot-desktop-yarndeps.lock > riot-desktop-yarndeps.nix
> +rm riot-desktop-yarndeps.lock

```suggestion
```

Wouldn't that defeat the purpose?
