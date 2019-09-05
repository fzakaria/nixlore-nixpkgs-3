From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minecraft: 2015-07-24 -> 2.1.5965 (closes #68123)
Date: Thu, 05 Sep 2019 23:12:08 +0000
Message-ID: <68175.rc321521649@nixpkgs.nixlore.dev>
In-Reply-To: <68175.patch.3a635da857bb@nixpkgs.nixlore.dev>
References: <68175@nixpkgs.nixlore.dev> <68175.patch.3a635da857bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68175#discussion_r321521649
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/minecraft/default.nix b/pkgs/games/minecraft/default.nix
> @@ -1,50 +1,95 @@
> [...]
> -    url = "https://s3.amazonaws.com/Minecraft.Download/launcher/Minecraft.jar";
> -    sha256 = "04pj4l5q0a64jncm2kk45r7nxnxa2z9n110dcxbbahdi6wk0png8";
> +    url = "https://launcher.mojang.com/download/Minecraft.deb";
> +    sha256 = "1n559ywicg72ia1szmncifpfvjbvrnw1c8b477zmyjmfcd1lirbn";
>    };
> 
> -  nativeBuildInputs = [ makeWrapper ];
> +  buildInputs = [ dpkg makeWrapper ];

```suggestion
  nativeBuildInputs = [ dpkg makeWrapper ];
```
