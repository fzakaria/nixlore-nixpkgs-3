From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mlflow-server: support additional packages for other database backends
Date: Mon, 11 May 2020 21:04:46 +0000
Message-ID: <87428.rc423318929@nixpkgs.nixlore.dev>
In-Reply-To: <87428.rc422573263@nixpkgs.nixlore.dev>
References: <87428@nixpkgs.nixlore.dev> <87428.rc422573263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87428#discussion_r423318929
X-GitHub-Login: jonringer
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

you may have to do `overridePythonAttrs`, I'm honestly not sure what the difference is
