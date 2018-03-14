From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Spacy
Date: Wed, 14 Mar 2018 18:17:39 +0000
Message-ID: <36899.rc174561332@nixpkgs.nixlore.dev>
In-Reply-To: <36899.patch.9478948f4dd8@nixpkgs.nixlore.dev>
References: <36899@nixpkgs.nixlore.dev> <36899.patch.9478948f4dd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36899#discussion_r174561332
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/thinc/default.nix b/pkgs/development/python-modules/thinc/default.nix
> @@ -64,22 +53,34 @@ in buildPythonPackage rec {
> [...]
> +  ] ++ lib.optional (pythonOlder "3.4") pathlib;
> +
> +
> +  checkInputs = [
> +    pytest
>    ];
>  
> +  preBuild = ''

`prePatch`
