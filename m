From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.imgaug: 0.3.0-patch
Date: Wed, 06 Nov 2019 23:41:40 +0000
Message-ID: <67494.rc343386084@nixpkgs.nixlore.dev>
In-Reply-To: <67494.patch.a9336e4c28c2@nixpkgs.nixlore.dev>
References: <67494@nixpkgs.nixlore.dev> <67494.patch.a9336e4c28c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67494#discussion_r343386084
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/imgaug/default.nix b/pkgs/development/python-modules/imgaug/default.nix
> @@ -9,12 +9,21 @@ buildPythonPackage rec {
>      sha256 = "42b0c4c8cbe197d4f5dbd33960a1140f8a0d9c22c0a8851306ecbbc032092de8";
>    };
>  
> +  postPatch = ''
> +    substituteInPlace requirements.txt \
> +      --replace "opencv-python" ""

I think should be `opencv-python-headless`
