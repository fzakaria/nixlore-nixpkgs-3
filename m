From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] platformio: remove marshmallow override
Date: Sat, 26 Dec 2026 02:07:03 +0000
Message-ID: <607168.rc5058304161@nixpkgs.nixlore.dev>
In-Reply-To: <607168.patch.30135b822c0d@nixpkgs.nixlore.dev>
References: <607168@nixpkgs.nixlore.dev> <607168.patch.30135b822c0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607168#discussion_r5058304161
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226020703.lP4Q1c_aiqFstErcSgf3DoBM2QYwSUZd87owYK_UyPk@z>

> diff --git a/pkgs/by-name/pl/platformio-core/package.nix b/pkgs/by-name/pl/platformio-core/package.nix
> @@ -56,7 +32,7 @@ buildPythonApplication rec {
>  
>    patches = [
>      (replaceVars ./interpreter.patch {
> -      interpreter = (python3Packages.python.withPackages (_: dependencies)).interpreter;
> +      interpreter = (python3.pkgs.python.withPackages (_: dependencies)).interpreter;

```suggestion
      interpreter = (python3.withPackages (_: dependencies)).interpreter;
```
