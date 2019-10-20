From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dnnl: init at 1.0.2
Date: Sun, 20 Oct 2019 21:33:17 +0000
Message-ID: <68014.rc336798751@nixpkgs.nixlore.dev>
In-Reply-To: <68014.rc336727915@nixpkgs.nixlore.dev>
References: <68014@nixpkgs.nixlore.dev> <68014.rc336727915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68014#discussion_r336798751
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/dnnl/default.nix b/pkgs/development/libraries/dnnl/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  patches = [ (substituteAll {
> +    src = ./bash-to-sh.patch;
> +    inherit bash;
> +  }) ];
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  buildInputs = lib.optional (mkl != null) mkl;

> One can either rely on MKL being allowed in the unfree list

I'M not sure what you mean by this. As far as I know in the current implementation nix would just always try to fulfill the MKL dependency, throwing an error when unfree packages are disabled. One could get around that by explicitly passing `null`, but a proper switch would be nicer.
