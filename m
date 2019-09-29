From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.pulseaudio: init at 0.1
Date: Sun, 29 Sep 2019 11:21:42 +0000
Message-ID: <69863.rc329349880@nixpkgs.nixlore.dev>
In-Reply-To: <69863.rc329347378@nixpkgs.nixlore.dev>
References: <69863@nixpkgs.nixlore.dev> <69863.rc329347378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69863#discussion_r329349880
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/lua-packages.nix b/pkgs/top-level/lua-packages.nix
> @@ -132,6 +132,39 @@ with self; {
>      };
>    };
>  
> +  pulseaudio = buildLuaPackage rec {
> +    pname = "pulseaudio";
> +    version = "0.1";
> +    name = "pulseaudio-${version}";

Yea I thought so too as well but I got an error about this attribute missing:

```
error: attribute 'name' missing, at /var/src/nixpkgs/pkgs/development/lua-modules/generic/default.nix:20:40
```

Well I guess it's an issue with `buildLuaPackage` but I'm not sure exactly where to fix it.
