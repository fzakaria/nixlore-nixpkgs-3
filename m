From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.imgaug: 0.3.0-patch
Date: Mon, 11 Nov 2019 21:40:21 +0000
Message-ID: <67494.rc344921808@nixpkgs.nixlore.dev>
In-Reply-To: <67494.rc343386084@nixpkgs.nixlore.dev>
References: <67494@nixpkgs.nixlore.dev> <67494.rc343386084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67494#discussion_r344921808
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

@Rakesh4G master is now on 0.3.0: https://github.com/NixOS/nixpkgs/commit/598db503ecdfbfa1ba400fef26edc5b67efb204b
