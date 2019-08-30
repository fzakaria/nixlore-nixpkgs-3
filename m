From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] colmap: init at 3.5
Date: Fri, 30 Aug 2019 12:19:51 +0000
Message-ID: <67759.rc319486081@nixpkgs.nixlore.dev>
In-Reply-To: <67759.patch.f33a122a18f9@nixpkgs.nixlore.dev>
References: <67759@nixpkgs.nixlore.dev> <67759.patch.f33a122a18f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67759#discussion_r319486081
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/colmap/default.nix b/pkgs/applications/science/misc/colmap/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +     rev = version;
> +     sha256 = "1vnb62p0y2bnga173wmjs0lnyqdjikv0fkcxjzxm8187khk2lly8";
> +  };
> +  
> +  buildInputs = [ boost_static ceres-solver eigen freeimage
> +                  glog libGLU glew
> +		  qt5.qtbase ] ++
> +		  lib.optionals cudaSupport [ cudatoolkit ];


```suggestion
		  lib.optional cudaSupport cudatoolkit;
```
