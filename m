From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vlang: init at 0.1.16
Date: Wed, 26 Jun 2019 19:22:04 +0000
Message-ID: <63738.rc297828247@nixpkgs.nixlore.dev>
In-Reply-To: <63738.patch.2ed179a7befc@nixpkgs.nixlore.dev>
References: <63738@nixpkgs.nixlore.dev> <63738.patch.2ed179a7befc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63738#discussion_r297828247
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/vlang/default.nix b/pkgs/development/compilers/vlang/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +        repo = "vc";
> +        rev = "a0b6d1ac1c43380134c4c4f584b5abde8b438d1e";
> +        sha256 = "0i5g38lfqbp8mzn8xas3sghmd6rdb2s8kr9ih25b0wxcjydmfv6h";
> +    };
> +
> +    buildInputs = [ glfw freetype curl ];
> +
> +    buildPhase = ''

This could use `runHook preBuild` and `runHook postBuild`. Same goes for the `installPhase`.
