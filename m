From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] platformio: remove marshmallow override
Date: Sat, 26 Dec 2026 02:07:10 +0000
Message-ID: <607168.rc5058304587@nixpkgs.nixlore.dev>
In-Reply-To: <607168.patch.967a6933db8c@nixpkgs.nixlore.dev>
References: <607168@nixpkgs.nixlore.dev> <607168.patch.967a6933db8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607168#discussion_r5058304587
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226020710.eM9X2o7SrI0NtIs9uB7QfvPrL5aY0BBOF6YqwJgzwjY@z>

> diff --git a/pkgs/by-name/pl/platformio-core/package.nix b/pkgs/by-name/pl/platformio-core/package.nix
> @@ -243,7 +219,7 @@ buildPythonApplication rec {
>    ];
>  
>    passthru = {
> -    python = python3Packages.python;
> +    python = python3.pkgs.python;

```suggestion
    python = python3;
```
