From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mdv: init at 1.6.3
Date: Wed, 21 Mar 2018 09:07:23 +0000
Message-ID: <37495.rc176015419@nixpkgs.nixlore.dev>
In-Reply-To: <37495.patch.b4010ba76b58@nixpkgs.nixlore.dev>
References: <37495@nixpkgs.nixlore.dev> <37495.patch.b4010ba76b58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37495#discussion_r176015419
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -20204,6 +20204,26 @@ EOF
> [...]
>    pypandoc = callPackage ../development/python-modules/pypandoc { };
>  
> +  mdv = buildPythonPackage rec {
> +    pname = "mdv";
> +    name = "${pname}-${version}";
> +    version = "1.6.3";
> +
> +    src = pkgs.fetchurl {

`fetchPypi`
