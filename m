From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix Tifffile
Date: Sun, 22 Dec 2019 20:15:32 +0000
Message-ID: <76148.rc360726323@nixpkgs.nixlore.dev>
In-Reply-To: <76148.rc360688757@nixpkgs.nixlore.dev>
References: <76148@nixpkgs.nixlore.dev> <76148.rc360688757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76148#discussion_r360726323
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tifffile/default.nix b/pkgs/development/python-modules/tifffile/default.nix
> @@ -23,11 +24,12 @@ buildPythonPackage rec {
>    '';
>  
>    propagatedBuildInputs = [ numpy ]
> -    ++ lib.optional isPy27 [ futures enum34 pathlib ];
> +    ++ lib.optional isPy27 [ futures enum34 pathlib ]
> +    ++ lib.optional isPy3k [ imagecodecs-lite ];

@JohnAZoidberg due to imagecodecs-lite being broken on python2: https://github.com/NixOS/nixpkgs/blob/6306baa8a2ad1f0db0994bc2a05278d0d3c8ffca/pkgs/top-level/python-packages.nix#L2627 and https://github.com/NixOS/nixpkgs/pull/62754#issuecomment-528038116. It is needed for both, however, so tifffile is now broken on python2
