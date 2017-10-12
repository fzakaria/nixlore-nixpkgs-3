From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] home-manager:init at 2017-10-11
Date: Thu, 12 Oct 2017 15:29:32 +0000
Message-ID: <30330.rc144325309@nixpkgs.nixlore.dev>
In-Reply-To: <30330.patch.74a2c4a141ec@nixpkgs.nixlore.dev>
References: <30330@nixpkgs.nixlore.dev> <30330.patch.74a2c4a141ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30330#discussion_r144325309
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/home-manager/default.nix b/pkgs/applications/misc/home-manager/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    substituteInPlace $out/bin/home-manager \
> +      --subst-var-by bash "${pkgs.bash}" \
> +      --subst-var-by coreutils "${pkgs.coreutils}" \
> +      --subst-var-by less "${pkgs.less}" \
> +      --subst-var-by MODULES_PATH '${modulesPathStr}' \
> +      --subst-var-by HOME_MANAGER_EXPR_PATH "${dot}.nix"
> +
> +    wrapProgram $out/bin/home-manager --prefix NIX_PATH : home-manager=${src}/modules

Instead of setting `NIX_PATH` here could set
```
--subst-var-by MODULES_PATH '${if modulesPath == null then "${src}/modules" else modulesPath}'
```
above. Then a user could override the path to the modules, if they want, but by default it should use the downloaded ones.
