From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] star: init at 2.5.3a
Date: Mon, 22 Jan 2018 22:51:29 +0000
Message-ID: <34156.rc163093187@nixpkgs.nixlore.dev>
In-Reply-To: <34156.patch.72d675b23cf1@nixpkgs.nixlore.dev>
References: <34156@nixpkgs.nixlore.dev> <34156.patch.72d675b23cf1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34156#discussion_r163093187
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/star/default.nix b/pkgs/applications/science/biology/star/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    rev = version;
> +    sha256 = "1fd9xl7i1zxgsxn2qf6gz8s42g2djm29qmp6qb35d8nnxh8ns54x";
> +  };
> +
> +  buildInputs = [ zlib ];
> +
> +  buildPhase = ''
> +    cd source

Why not use `sourceRoot`? See https://nixos.org/nixpkgs/manual/#ssec-unpack-phase.
