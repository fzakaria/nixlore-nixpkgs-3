From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mxnet: 1.1.0 -> 1.2.0
Date: Thu, 12 Jul 2018 05:06:13 +0000
Message-ID: <42807.rc201910409@nixpkgs.nixlore.dev>
In-Reply-To: <42807.patch.344b2ac638b9@nixpkgs.nixlore.dev>
References: <42807@nixpkgs.nixlore.dev> <42807.patch.344b2ac638b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42807#discussion_r201910409
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -8195,22 +8201,8 @@ in {
> [...]
> -
> -    meta = {
> -      description = "Simple Python interface for Graphviz";
> -      homepage = https://github.com/xflr6/graphviz;
> -      license = licenses.mit;
> -    };
> +  graphviz = callPackage ../development/python-modules/graphviz {
> +    pkgs_graphviz = pkgs.graphviz;

no need to call it `pkgs_graphviz`, just call the parameter `graphviz` and use `inherit (pkgs) graphviz`
