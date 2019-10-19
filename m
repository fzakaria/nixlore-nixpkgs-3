From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dnnl: init at 1.0.2
Date: Sat, 19 Oct 2019 08:35:04 +0000
Message-ID: <68014.rc336727915@nixpkgs.nixlore.dev>
In-Reply-To: <68014.patch.533af7346088@nixpkgs.nixlore.dev>
References: <68014@nixpkgs.nixlore.dev> <68014.patch.533af7346088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68014#discussion_r336727915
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

Would something like [this](https://github.com/NixOS/nixpkgs/pull/69454/files#diff-4c48ecaa454daa000c372b8b2ca7cfbeR143) be appropriate here?
