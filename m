From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] betterdiscordctl: init at 1.7.0
Date: Sat, 04 Jul 2020 09:37:02 +0000
Message-ID: <86943.rc449757365@nixpkgs.nixlore.dev>
In-Reply-To: <86943.rc449747524@nixpkgs.nixlore.dev>
References: <86943@nixpkgs.nixlore.dev> <86943.rc449747524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86943#discussion_r449757365
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/betterdiscordctl/default.nix b/pkgs/tools/misc/betterdiscordctl/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +      sha256 = "003zqd9ljb9h674sjwjvvdfs7q4cw0p1ydg3lax132vb4vz9k0zi";
> +    })
> +  ];
> +
> +  preBuild = ''
> +    substituteInPlace betterdiscordctl \
> +      --replace "DISABLE_UPGRADE=" "DISABLE_UPGRADE=1" \
> +      --replace "nix=" "nix=yes"

Mhm, I'm not sure if that's possible, sadly. Should indeed not really matter though.
