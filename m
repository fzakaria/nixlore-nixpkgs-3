From: "jyp" <jyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.tensorflow 1.0
Date: Wed, 22 Feb 2017 06:15:40 +0000
Message-ID: <23040.rc102390539@nixpkgs.nixlore.dev>
In-Reply-To: <23040.patch.da4384c6ece8@nixpkgs.nixlore.dev>
References: <23040@nixpkgs.nixlore.dev> <23040.patch.da4384c6ece8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23040#discussion_r102390539
X-GitHub-Login: jyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow/default.nix b/pkgs/development/python-modules/tensorflow/default.nix
> @@ -17,20 +17,20 @@
> [...]
>  
>    src = fetchurl {
>      url = if stdenv.isDarwin then
> -      "https://storage.googleapis.com/tensorflow/mac/cpu/tensorflow-${version}-py2-none-any.whl" else
> -      "https://storage.googleapis.com/tensorflow/linux/cpu/tensorflow-${version}-cp27-none-linux_x86_64.whl";
> +      "https://storage.googleapis.com/tensorflow/mac/cpu/tensorflow-${version}-py3-none-any.whl" else
> +      "https://storage.googleapis.com/tensorflow/linux/cpu/tensorflow-${version}-cp35-cp35m-linux_x86_64.whl";
>      sha256 = if stdenv.isDarwin then

Could you please leave the 2.7 version in? Like this: https://github.com/NixOS/nixpkgs/pull/20794/commits/69c9298259c21ef52c41b3e6f9f1b760ffa8ee41
