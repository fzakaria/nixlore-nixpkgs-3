From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyopencl: fix build
Date: Mon, 11 Mar 2019 22:35:08 +0000
Message-ID: <56082.rc264458375@nixpkgs.nixlore.dev>
In-Reply-To: <56082.rc258804106@nixpkgs.nixlore.dev>
References: <56082@nixpkgs.nixlore.dev> <56082.rc258804106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56082#discussion_r264458375
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyopencl/default.nix b/pkgs/development/python-modules/pyopencl/default.nix
> @@ -11,16 +11,18 @@
> [...]
>    version = "2018.2.2";
>  
>    checkInputs = [ pytest ];
> -  buildInputs = [ opencl-headers ocl-icd ];
> +  buildInputs = [ opencl-headers ocl-icd pkgs.pybind11 ];
>  
> -  propagatedBuildInputs = [ numpy cffi pytools decorator appdirs six Mako ];
> +  propagatedBuildInputs = [ numpy cffi pytools decorator appdirs six Mako pybind11 ];

you're right. Updated the patch accordingly.
