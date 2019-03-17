From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.rabbitpy: Fix build
Date: Sun, 17 Mar 2019 21:25:02 +0000
Message-ID: <56853.rc266259820@nixpkgs.nixlore.dev>
In-Reply-To: <56853.rc262314576@nixpkgs.nixlore.dev>
References: <56853@nixpkgs.nixlore.dev> <56853.rc262314576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56853#discussion_r266259820
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rabbitpy/default.nix b/pkgs/development/python-modules/rabbitpy/default.nix
> @@ -18,6 +18,11 @@ buildPythonPackage rec {
>    buildInputs = [ mock nose ];
>    propagatedBuildInputs = [ pamqp ];
> 
> +  postPatch = ''
> +    substituteInPlace setup.py \
> +      --replace 'pamqp>=1.6.1,<2.0' 'pamqp'

It seems the restriction of <2.0 was done before pamqp 2.0 was even released, so it seems this was made as a precautionary measure. Nevertheless I did open: https://github.com/gmr/rabbitpy/issues/118
