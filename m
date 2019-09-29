From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.pulseaudio: init at 0.1
Date: Sun, 29 Sep 2019 10:08:38 +0000
Message-ID: <69863.rc329347378@nixpkgs.nixlore.dev>
In-Reply-To: <69863.patch.bed90757e44a@nixpkgs.nixlore.dev>
References: <69863@nixpkgs.nixlore.dev> <69863.patch.bed90757e44a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69863#discussion_r329347378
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

this line is not needed, since it gets created automatically by `pname` and `version`
