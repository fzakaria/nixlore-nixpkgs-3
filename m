From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mlflow-server: support additional packages for other database backends
Date: Sun, 10 May 2020 02:22:12 +0000
Message-ID: <87428.rc422573263@nixpkgs.nixlore.dev>
In-Reply-To: <87428.patch.39348c0a997e@nixpkgs.nixlore.dev>
References: <87428@nixpkgs.nixlore.dev> <87428.patch.39348c0a997e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87428#discussion_r422573263
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mlflow-server/default.nix b/pkgs/servers/mlflow-server/default.nix
> @@ -10,7 +10,8 @@ py.toPythonApplication
>      propagatedBuildInputs = old.propagatedBuildInputs ++ [
>        py.boto3
>        py.mysqlclient
> -    ];
> +      py.psycopg2
> +    ] ++ additionalPackages;

This seems unnecessary, since you can just take the resulting python application and call it with `overrideAttrs` to add more `propagatedBuildInputs` without the extra hook, right?
