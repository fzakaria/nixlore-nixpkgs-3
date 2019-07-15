From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pyspark: call wrapped python script correctly
Date: Mon, 15 Jul 2019 06:38:41 +0000
Message-ID: <64740.rc303300061@nixpkgs.nixlore.dev>
In-Reply-To: <64740.patch.e4942731b45c@nixpkgs.nixlore.dev>
References: <64740@nixpkgs.nixlore.dev> <64740.patch.e4942731b45c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64740#discussion_r303300061
X-GitHub-Login: FRidh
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

Please avoid exporting `PYTHONPATH`.
