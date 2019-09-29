From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.pulseaudio: init at 0.1
Date: Sun, 29 Sep 2019 12:45:41 +0000
Message-ID: <69863.rc329352264@nixpkgs.nixlore.dev>
In-Reply-To: <69863.rc329347378@nixpkgs.nixlore.dev>
References: <69863@nixpkgs.nixlore.dev> <69863.rc329347378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69863#discussion_r329352264
X-GitHub-Login: lassulus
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

hmm, you are indeed right. So I guess we can leave it at that and fix `buildLuaPackage` at a later point.
