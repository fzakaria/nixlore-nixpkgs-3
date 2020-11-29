From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nicotine-plus: 1.4.1 -> unstable-2020-05-24
Date: Sun, 29 Nov 2020 02:42:32 +0000
Message-ID: <86683.rc532133578@nixpkgs.nixlore.dev>
In-Reply-To: <86683.patch.637df7cd2fda@nixpkgs.nixlore.dev>
References: <86683@nixpkgs.nixlore.dev> <86683.patch.637df7cd2fda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86683#discussion_r532133578
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/miniupnpc/default.nix b/pkgs/development/python-modules/miniupnpc/default.nix
> @@ -1,18 +1,14 @@
> [...]
> -  meta = with stdenv.lib; {
> +  meta = {
>      description = "miniUPnP client";
>      homepage = "http://miniupnp.free.fr/";
> -    license = licenses.mit;
> -    maintainers = with maintainers; [ peterhoeg ];
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ peterhoeg ];

```suggestion
    license = licenses.mit;
    maintainers = ib.maintainers; [ peterhoeg ];
```
