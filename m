From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unison-ucm: init at 1.0.M1c alpha
Date: Wed, 07 Aug 2019 21:24:20 +0000
Message-ID: <66249.rc311769728@nixpkgs.nixlore.dev>
In-Reply-To: <66249.patch.4673896662e1@nixpkgs.nixlore.dev>
References: <66249@nixpkgs.nixlore.dev> <66249.patch.4673896662e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66249#discussion_r311769728
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/unison/default.nix b/pkgs/development/compilers/unison/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +      sha256 = "1iwynqnp1i39pyq9wc01x7y22y1qa0rrjlx40jjdgnj23y1r6jk4";
> +    };
> +
> +  # TODO: Use the explicit "dontFoo" options once unpacking support is fixed
> +  # to not have "no new directories created" as a fatal condition.
> +  dontBuild = true;
> +  dontConfigure = true;
> +  phases = "installPhase";

Just do
```
sourceRoot= ".";
```

and this should work. followed by fixing https://github.com/NixOS/nixpkgs/pull/66249/files#r311720855
