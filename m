From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mxnet: 1.1.0 -> 1.2.0
Date: Thu, 12 Jul 2018 05:05:03 +0000
Message-ID: <42807.rc201910244@nixpkgs.nixlore.dev>
In-Reply-To: <42807.patch.344b2ac638b9@nixpkgs.nixlore.dev>
References: <42807@nixpkgs.nixlore.dev> <42807.patch.344b2ac638b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42807#discussion_r201910244
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -1860,14 +1862,18 @@ in {
>      inherit (pkgs.mxnet) name version src meta;
>  
>      buildInputs = [ pkgs.mxnet ];
> -    propagatedBuildInputs = with self; [ requests numpy graphviz ];
> +    propagatedBuildInputs = with self; [ requests numpy graphviz onnx ];

We are moving Python expressions out of `pkgs/top-level/python-packages.nix` into `pkgs/development/python-modules/<module>/default.nix`.

Please move the expression there, and call it from `pkgs/top-level/python-packages.nix` using `callPackage ../development/python-modules/<package> { };`.
