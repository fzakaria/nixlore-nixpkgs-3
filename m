From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rhine-music: init at 1.3.25
Date: Mon, 23 Nov 2026 15:24:19 +0000
Message-ID: <587941.rc4667861517@nixpkgs.nixlore.dev>
In-Reply-To: <587941.patch.1769f07c087b@nixpkgs.nixlore.dev>
References: <587941@nixpkgs.nixlore.dev> <587941.patch.1769f07c087b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587941#discussion_r4667861517
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261123152419.t6ihlR-nTrRpGNQkLTOHHVR2caqVwMto8LHl2eLvtac@z>

> diff --git a/pkgs/by-name/rh/rhine-music/package.nix b/pkgs/by-name/rh/rhine-music/package.nix
> @@ -0,0 +1,207 @@
> [...]
> +      mpl20
> +      boost
> +      ofl
> +      unfree
> +    ];
> +    maintainers = with lib.maintainers; [ Booker786 ];
> +    mainProgram = "RhineMusicDatabase";
> +    platforms = [ "x86_64-linux" ];

There doesn't seem to be anything `x86_64`-specific in the linux build (with FidelityFX disabled), and I verified that it builds and passes all build-time checks on `aarch64-linux` as well.

```suggestion
    platforms = lib.platforms.linux;
```
