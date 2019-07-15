From: "mattmelling" <mattmelling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pyspark: call wrapped python script correctly
Date: Mon, 15 Jul 2019 20:05:13 +0000
Message-ID: <64740.rc303611911@nixpkgs.nixlore.dev>
In-Reply-To: <64740.rc303300061@nixpkgs.nixlore.dev>
References: <64740@nixpkgs.nixlore.dev> <64740.rc303300061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64740#discussion_r303611911
X-GitHub-Login: mattmelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyspark/default.nix b/pkgs/development/python-modules/pyspark/default.nix
> @@ -17,6 +17,14 @@ buildPythonPackage rec {
> [...]
>    '';
> 
> +  postFixup = ''
> +    # Original python script is wrapped, also make sure that python search path
> +    # includes SPARK_HOME
> +    substituteInPlace $out/bin/find-spark-home \
> +        --replace 'export SPARK_HOME=$($PYSPARK_DRIVER_PYTHON "$FIND_SPARK_HOME_PYTHON_SCRIPT")' \
> +                  'export SPARK_HOME=$("$FIND_SPARK_HOME_PYTHON_SCRIPT")''\n  export PYTHONPATH="$(dirname $SPARK_HOME):$PYTHONPATH"'

@FRidh Is it OK to modify an existing `PYTHONPATH` export in `$out/bin/pyspark` (latest commit) rather than adding a new one in `find-spark-home`? I can't think of a better way to change the search path.
