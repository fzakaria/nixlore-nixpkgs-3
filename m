From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unison-ucm: init at 1.0.M1c alpha
Date: Wed, 07 Aug 2019 19:17:35 +0000
Message-ID: <66249.rc311720681@nixpkgs.nixlore.dev>
In-Reply-To: <66249.patch.4673896662e1@nixpkgs.nixlore.dev>
References: <66249@nixpkgs.nixlore.dev> <66249.patch.4673896662e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66249#discussion_r311720681
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/unison/default.nix b/pkgs/development/compilers/unison/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +      sha256 = "1iwynqnp1i39pyq9wc01x7y22y1qa0rrjlx40jjdgnj23y1r6jk4";
> +    };
> +
> +  phases = "installPhase";
> +
> +  # There must be a simpler "just unpack and copy, dammit" standard derivation.
> +  installPhase = ''
> +    mkdir -p ${placeholder "out"}/bin

```suggestion
    mkdir -p $out/bin
```

I don't see this done typically in `installPhase`
