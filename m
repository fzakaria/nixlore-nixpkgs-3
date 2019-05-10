From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] home-assistant: add sonos component dependencies
Date: Fri, 10 May 2019 13:55:46 +0000
Message-ID: <60853.rc282894308@nixpkgs.nixlore.dev>
In-Reply-To: <60853@nixpkgs.nixlore.dev>
References: <60853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60853#discussion_r282894308
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysonos/default.nix b/pkgs/development/python-modules/pysonos/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    mock sphinx sphinx_rtd_theme
> +  ];
> +
> +  meta = {
> +    homepage = https://github.com/amelchio/pysonos;
> +    description = "A SoCo fork with fixes for Home Assistant";
> +    license = lib.licenses.mit;
> +    maintainers = "juaningan";

```suggestion
    maintainers = with lib.maintainers; [ juaningan ];
```
