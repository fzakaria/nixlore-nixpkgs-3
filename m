From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.sanic: 19.3.1 -> 19.6.3 (and fix websockets and other issues)
Date: Mon, 23 Sep 2019 22:37:30 +0000
Message-ID: <68321.rc327359700@nixpkgs.nixlore.dev>
In-Reply-To: <68321.patch.a3e33b69bac8@nixpkgs.nixlore.dev>
References: <68321@nixpkgs.nixlore.dev> <68321.patch.a3e33b69bac8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68321#discussion_r327359700
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/uvicorn/default.nix b/pkgs/development/python-modules/uvicorn/default.nix
> @@ -35,6 +35,11 @@ buildPythonPackage rec {
>  
>    patches = [ ./setup.patch ];
>  
> +  # LICENCE.md gets propagated without this, causing collisions

```suggestion
  # LICENCE.md gets propagated without this, causing collisions
  # see https://github.com/encode/uvicorn/issues/392
```
