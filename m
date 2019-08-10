From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scribusUnstable: 2019-01-16 -> 1.5.5
Date: Sat, 10 Aug 2019 12:12:04 +0000
Message-ID: <66389.rc312700951@nixpkgs.nixlore.dev>
In-Reply-To: <66389.patch.c39818d3dcaf@nixpkgs.nixlore.dev>
References: <66389@nixpkgs.nixlore.dev> <66389.patch.c39818d3dcaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66389#discussion_r312700951
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/scribus/unstable.nix b/pkgs/applications/office/scribus/unstable.nix
> @@ -1,26 +1,24 @@
> [...]
> +    url = "mirror://sourceforge/${pname}/${pname}-devel/${pname}-${version}.tar.xz";
> +    sha256 = "eQiyGmzoQyafWM7fX495GJMlfmIBzOX73ccNrKL+P3E=";
>    };
>  
>    enableParallelBuilding = true;
>  
> -  nativeBuildInputs = [ wrapQtAppsHook ];
> +  nativeBuildInputs = [ pkgconfig cmake wrapQtAppsHook ];

```suggestion
  nativeBuildInputs = [ pkgconfig cmake  ];
```
