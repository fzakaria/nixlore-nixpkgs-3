From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Init shiori
Date: Sun, 22 Sep 2019 16:32:42 +0000
Message-ID: <69255.rc326909301@nixpkgs.nixlore.dev>
In-Reply-To: <69255.patch.367cd2c7f8c7@nixpkgs.nixlore.dev>
References: <69255@nixpkgs.nixlore.dev> <69255.patch.367cd2c7f8c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69255#discussion_r326909301
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/shiori.nix b/nixos/modules/services/web-apps/shiori.nix
> @@ -0,0 +1,50 @@
> [...]
> +        DynamicUser = true;
> +        Environment = "SHIORI_DIR=/var/lib/shiori";
> +        StateDirectory = "shiori";
> +      };
> +    };
> +  };
> +
> +  meta.maintainers = with lib.maintainers; [ minijackson ];

```suggestion
  meta.maintainers = with maintainers; [ minijackson ];
```
you already have `with lib;` higher up
