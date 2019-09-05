From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minecraft: 2015-07-24 -> 2.1.5965 (closes #68123)
Date: Thu, 05 Sep 2019 22:57:59 +0000
Message-ID: <68175.rc321518210@nixpkgs.nixlore.dev>
In-Reply-To: <68175.patch.3a635da857bb@nixpkgs.nixlore.dev>
References: <68175@nixpkgs.nixlore.dev> <68175.patch.3a635da857bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68175#discussion_r321518210
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/minecraft/default.nix b/pkgs/games/minecraft/default.nix
> @@ -1,50 +1,95 @@
> [...]
> -      --suffix LD_LIBRARY_PATH : ${libPath}
> +    mv opt $out/opt
> +
> +    mv usr/share $out/share
> +
> +    substituteInPlace $out/share/applications/minecraft-launcher.desktop --replace /opt $out/opt
> +
> +    makeWrapper $out/opt/minecraft-launcher/minecraft-launcher $out/bin/minecraft-launcher --prefix LD_LIBRARY_PATH : ${envLibs} --prefix PATH : ${stdenv.lib.makeBinPath [ jre ]}

```suggestion
    makeWrapper $out/opt/minecraft-launcher/minecraft-launcher $out/bin/minecraft-launcher \
      --prefix LD_LIBRARY_PATH : ${envLibs} \ 
      --prefix PATH : ${stdenv.lib.makeBinPath [ jre ]}
```
