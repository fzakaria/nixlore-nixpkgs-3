From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ripcord: init at 0.4.23
Date: Thu, 05 Mar 2020 18:16:20 +0000
Message-ID: <80402.rc388473491@nixpkgs.nixlore.dev>
In-Reply-To: <80402.patch.a4191571d666@nixpkgs.nixlore.dev>
References: <80402@nixpkgs.nixlore.dev> <80402.patch.a4191571d666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80402#discussion_r388473491
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/ripcord/default.nix b/pkgs/applications/networking/instant-messengers/ripcord/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +
> +    for size in 16 32 48 64 72 96 128 192 256 512 1024; do
> +      mkdir -p $out/share/icons/hicolor/"$size"x"$size"/apps
> +      convert -resize "$size"x"$size" Ripcord_Icon.png $out/share/icons/hicolor/"$size"x"$size"/apps/ripcord.png
> +    done
> +
> +    chmod 755 $out/$(cat AppRun)
> +    makeWrapper $out/$(cat AppRun) $out/bin/ripcord \

```suggestion
    makeQtWrapper $out/$(cat AppRun) $out/bin/ripcord \
```

 you should also set `dontWrapQtApps = true;`
