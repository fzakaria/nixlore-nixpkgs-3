From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rpgframework: init at 5.6.1; commlink6: init at 1.14.0
Date: Fri, 27 Nov 2026 15:05:24 +0000
Message-ID: <589177.rc4720944551@nixpkgs.nixlore.dev>
In-Reply-To: <589177.patch.84da4632f6ff@nixpkgs.nixlore.dev>
References: <589177@nixpkgs.nixlore.dev> <589177.patch.84da4632f6ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589177#discussion_r4720944551
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261127150524.H_9EQkn8LQpNXPiXEUtRmMbLUDyXZSuCpYBBYy05TL0@z>

> diff --git a/pkgs/by-name/rp/rpgframework/package.nix b/pkgs/by-name/rp/rpgframework/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +    homepage = "https://www.rpgframework.de";
> +    downloadPage = "https://bitbucket.org/rpgframework-cloud/rpgframework/src/master/";
> +    license = lib.licenses.gpl2Only;
> +    maintainers = with lib.maintainers; [ guelakais ];
> +    platforms = with lib.platforms; [
> +      linux
> +      windows
> +    ];

`lib.platforms.linux` and `lib.platforms.windows` are lists.

```suggestion
    platforms = with lib.platforms; linux ++ windows;
```
