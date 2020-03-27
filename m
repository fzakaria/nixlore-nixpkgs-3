From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] pythonPackages.pyscf: init at 1.7.1
Date: Fri, 27 Mar 2020 19:19:21 +0000
Message-ID: <78872.rc399488912@nixpkgs.nixlore.dev>
In-Reply-To: <78872.patch.a5e4fc6efaed@nixpkgs.nixlore.dev>
References: <78872@nixpkgs.nixlore.dev> <78872.patch.a5e4fc6efaed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78872#discussion_r399488912
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyscf/default.nix b/pkgs/development/python-modules/pyscf/default.nix
> @@ -1,57 +1,143 @@
> [...]
>      "-DBUILD_XCFUN=0"
> +    "-DENABLE_XCFUN=1"
>    ];
> -  dontUseCmakeConfigure = true;
> +  # Configure CMake to build C files in pyscf/lib
> +  preConfigure = ''
> +    pushd pyscf/lib
> +  '';

might not work depending on PWD
```suggestion
  cmakeDir = "pyscf/lib";
```
