From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.elasticsearch-curator: Jailbreak click
Date: Tue, 19 Mar 2019 21:33:16 +0000
Message-ID: <57912.rc267106769@nixpkgs.nixlore.dev>
In-Reply-To: <57912.patch.63f143e5ec01@nixpkgs.nixlore.dev>
References: <57912@nixpkgs.nixlore.dev> <57912.patch.63f143e5ec01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57912#discussion_r267106769
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/elasticsearch-curator/default.nix b/pkgs/development/python-modules/elasticsearch-curator/default.nix
> @@ -45,6 +45,13 @@ buildPythonPackage rec {
>      funcsigs
>    ];
> 
> +  postPatch = ''
> +    substituteInPlace setup.cfg \
> +      --replace 'click>=6.7,<7.0' 'click'
> +    substituteInPlace setup.py \
> +      --replace 'click>=6.7,<7.0' 'click'

You're sure both of these need to be patched?
