From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.poetry: install shell completions
Date: Wed, 27 Feb 2019 13:02:19 +0000
Message-ID: <56459.rc260737131@nixpkgs.nixlore.dev>
In-Reply-To: <56459.rc260735013@nixpkgs.nixlore.dev>
References: <56459@nixpkgs.nixlore.dev> <56459.rc260735013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56459#discussion_r260737131
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/poetry/default.nix b/pkgs/development/python-modules/poetry/default.nix
> @@ -60,6 +60,15 @@ in buildPythonPackage rec {
>    ] ++ lib.optionals (isPy27 || isPy34) [ typing pathlib2 ]
>      ++ lib.optionals isPy27 [ virtualenv functools32 ];
>  
> +  postInstall = ''
> +    mkdir -p "$out/etc/bash_completion.d"
> +    "$out/bin/poetry" completions bash > "$out/etc/bash_completion.d/poetry.bash-completion"

Thanks! Learning new things every day :)
