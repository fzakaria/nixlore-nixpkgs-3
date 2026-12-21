From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wayscriber: 0.9.21 -> 0.9.33, add devmobasa and PerchunPak as maintainers
Date: Mon, 21 Dec 2026 19:10:57 +0000
Message-ID: <582779.rc5006499852@nixpkgs.nixlore.dev>
In-Reply-To: <582779.patch.0c62872bab42@nixpkgs.nixlore.dev>
References: <582779@nixpkgs.nixlore.dev> <582779.patch.0c62872bab42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582779#discussion_r5006499852
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221191057.IPMHpiss04F7SQ5zNXVYRhyW7NmoRFvurjm3cC4m1KY@z>

> diff --git a/pkgs/by-name/wa/wayscriber/package.nix b/pkgs/by-name/wa/wayscriber/package.nix
> @@ -4,44 +4,96 @@
> [...]
>      owner = "devmobasa";
>      repo = "wayscriber";
>      tag = "v${finalAttrs.version}";
> -    hash = "sha256-g9LFceW05miR6PyHb6p3RvB1mnhAI/V/AeAYtmGplSA=";
> +    hash = "sha256-3KzXoo3Kf5lwzfVBE0df+oxXW1l0hsHABaCjYJR+FKM=";
>    };
> -  nativeBuildInputs = [ pkg-config ];
> +

Please set `` to disable automatic updates check, it will not work with nixpkgs

```suggestion
  env.WAYSCRIBER_NO_UPDATE_CHECK = "1";
```

[It is also a build-time flag](https://github.com/devmobasa/wayscriber/blob/429cf30f37403a5623e337f94f1d8e536213e35f/docs/CONFIG.md?plain=1#L948), we don't have to add it to the wrapper
