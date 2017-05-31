From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] TheanoWithCuda: cudnn shouldn't be optional
Date: Wed, 31 May 2017 10:51:16 +0000
Message-ID: <26263.rc119327597@nixpkgs.nixlore.dev>
In-Reply-To: <26263.patch.20730dc2805b@nixpkgs.nixlore.dev>
References: <26263@nixpkgs.nixlore.dev> <26263.patch.20730dc2805b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26263#discussion_r119327597
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/Theano/theano-with-cuda/default.nix b/pkgs/development/python-modules/Theano/theano-with-cuda/default.nix
> @@ -56,7 +56,7 @@ buildPythonPackage rec {
>      pycuda
>      cudatoolkit
>      libgpuarray
> -  ] ++ (stdenv.lib.optional (cudnn != null) [ cudnn ]);
> +  ] ++ (stdenv.lib.optional (cudnn != null) cudnn);

Why would cudnn be optional? I think there's no reason and it should simply be added to the list, unconditionally.
