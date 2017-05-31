From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] TheanoWithCuda: cudnn shouldn't be optional
Date: Wed, 31 May 2017 18:21:06 +0000
Message-ID: <26263.rc119434876@nixpkgs.nixlore.dev>
In-Reply-To: <26263.rc119327597@nixpkgs.nixlore.dev>
References: <26263@nixpkgs.nixlore.dev> <26263.rc119327597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26263#discussion_r119434876
X-GitHub-Login: twhitehead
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

I don't know why it would have been optional.  From the blame history it seems that is just how @artuuge wrote it in the original commit.  I can certainly adjust the pull to just include it unconditionally.
