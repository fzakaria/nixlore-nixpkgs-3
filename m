From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python.pkgs.tensorflow: wheel version
Date: Wed, 30 May 2018 15:04:40 +0000
Message-ID: <41259.rc191804934@nixpkgs.nixlore.dev>
In-Reply-To: <41259.patch.82540b5e1a1c@nixpkgs.nixlore.dev>
References: <41259@nixpkgs.nixlore.dev> <41259.patch.82540b5e1a1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41259#discussion_r191804934
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow/bin.nix b/pkgs/development/python-modules/tensorflow/bin.nix
> @@ -38,14 +75,33 @@ buildPythonPackage rec {
> [...]
> +
>    meta = with stdenv.lib; {
>      description = "Computation using data flow graphs for scalable machine learning";
>      homepage = http://tensorflow.org;
>      license = licenses.asl20;
>      maintainers = with maintainers; [ jyp abbradar ];
> -    platforms = platforms.darwin;
> +    platforms = with platforms; if cudaSupport then linux else linux ++ darwin;

lib.optionals
