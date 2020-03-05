From: "bignaux" <bignaux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ripcord: init at 0.4.23
Date: Thu, 05 Mar 2020 05:57:21 +0000
Message-ID: <80402.rc388091438@nixpkgs.nixlore.dev>
In-Reply-To: <80402.patch.a4191571d666@nixpkgs.nixlore.dev>
References: <80402@nixpkgs.nixlore.dev> <80402.patch.a4191571d666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80402#discussion_r388091438
X-GitHub-Login: bignaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/ripcord/default.nix b/pkgs/applications/networking/instant-messengers/ripcord/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +    cp -r . $out
> +    install -Dm755 Ripcord.desktop $out/share/applications/ripcord.desktop
> +
> +    for size in 16 32 48 64 72 96 128 192 256 512 1024; do
> +      mkdir -p $out/share/icons/hicolor/"$size"x"$size"/apps
> +      convert -resize "$size"x"$size" Ripcord_Icon.png $out/share/icons/hicolor/"$size"x"$size"/apps/ripcord.png
> +    done
> +

I know a lot of people and me do that, but i wonder if it's useful to have all this size version. The next part of my job would be to automate this part of the appimages expression. I made some progress to soulseekqt ( #75392 ) to approach this. I'm working on a desktop file tool so we could read icon and binary (getter) and that should help for this latest task.
