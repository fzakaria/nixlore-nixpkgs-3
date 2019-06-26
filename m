From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vlang: init at 0.1.16
Date: Wed, 26 Jun 2019 15:49:58 +0000
Message-ID: <63738.rc297741365@nixpkgs.nixlore.dev>
In-Reply-To: <63738.patch.2ed179a7befc@nixpkgs.nixlore.dev>
References: <63738@nixpkgs.nixlore.dev> <63738.patch.2ed179a7befc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63738#discussion_r297741365
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/vlang/default.nix b/pkgs/development/compilers/vlang/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    };
> +
> +    buildInputs = [ glfw freetype curl ];
> +
> +    buildPhase = ''
> +        export HOME=`pwd`
> +        cd compiler
> +        cc -std=gnu11 -w -o v ${vc}/v.c

This is not easily overridable. Consider replacing `${vc}` with `$vc` and moving `vc` to derivation attribute.
