From: "cstich" <cstich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Allow cupy to find the thrust library
Date: Fri, 31 Jan 2020 16:02:38 +0000
Message-ID: <78611.rc373554857@nixpkgs.nixlore.dev>
In-Reply-To: <78611.rc372773680@nixpkgs.nixlore.dev>
References: <78611@nixpkgs.nixlore.dev> <78611.rc372773680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78611#discussion_r373554857
X-GitHub-Login: cstich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cupy/default.nix b/pkgs/development/python-modules/cupy/default.nix
> @@ -18,6 +18,12 @@ buildPythonPackage rec {
>      mock
>    ];
>  
> +  preConfigure = ''
> +      export CUDA_PATH=${cudatoolkit}
> +  ''; 
> +
> +

Done
