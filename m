From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] luaposix: 33.4.0 -> 34.0.4, add dependencies
Date: Fri, 09 Mar 2018 10:52:48 +0000
Message-ID: <35581.rc173420083@nixpkgs.nixlore.dev>
In-Reply-To: <35581.patch.5ededa610b02@nixpkgs.nixlore.dev>
References: <35581@nixpkgs.nixlore.dev> <35581.patch.5ededa610b02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35581#discussion_r173420083
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/lua-packages.nix b/pkgs/top-level/lua-packages.nix
> @@ -43,6 +43,35 @@ let
> [...]
> +      owner = "keplerproject";
> +      repo = "lua-compat-5.2";
> +      rev = "bitlib-${version}";
> +      sha256 = "1ipqlbvb5w394qwhm2f3w6pdrgy8v4q8sps5hh3pqz14dcqwakhj";
> +    };
> +
> +    buildPhase = ''
> +      cc -shared -I${lua}/include -Ic-api lbitlib.c -o bit32.so

Can you try to add `lua` to buildInputs instead?
