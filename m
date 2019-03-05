From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.rabbitpy: Fix build
Date: Tue, 05 Mar 2019 01:27:39 +0000
Message-ID: <56853.rc262314576@nixpkgs.nixlore.dev>
In-Reply-To: <56853.patch.c3cd51c72583@nixpkgs.nixlore.dev>
References: <56853@nixpkgs.nixlore.dev> <56853.patch.c3cd51c72583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56853#discussion_r262314576
X-GitHub-Login: worldofpeace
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

Why do they have this restriction? (possible side effects)
