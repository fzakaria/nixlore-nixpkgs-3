From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.rabbitpy: Fix build
Date: Sun, 17 Mar 2019 21:43:56 +0000
Message-ID: <56853.rc266260800@nixpkgs.nixlore.dev>
In-Reply-To: <56853.rc262314576@nixpkgs.nixlore.dev>
References: <56853@nixpkgs.nixlore.dev> <56853.rc262314576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56853#discussion_r266260800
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

> It seems the restriction of <2.0 was done before pamqp 2.0 was even released, so it seems this was made as a precautionary measure.

Right, and that makes think that there could be problems

>  Nevertheless I did open: gmr/rabbitpy#118

Good, at least they can know that people are using it with that version.
