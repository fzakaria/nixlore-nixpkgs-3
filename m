From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.mlflow: init at 1.4.0
Date: Thu, 05 Dec 2019 00:54:19 +0000
Message-ID: <74091.rc354062946@nixpkgs.nixlore.dev>
In-Reply-To: <74091.rc353993328@nixpkgs.nixlore.dev>
References: <74091@nixpkgs.nixlore.dev> <74091.rc353993328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74091#discussion_r354062946
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/databricks-cli/default.nix b/pkgs/development/python-modules/databricks-cli/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  };
> +
> +  checkInputs = [
> +    pytest
> +  ];
> +
> +  checkPhase = "pytest tests";
> +  # tests folder is missing in PyPI

The tests require internet access: https://github.com/databricks/databricks-cli/blob/aad9f95bffbc607b02558b0a847041e9e8fe93c9/tests/runs/test_cli.py#L58. The package is needed in mlflow due to this import: https://github.com/mlflow/mlflow/blob/279669ff4d198b2c662e9ee60f8575e421b2ae91/mlflow/utils/databricks_utils.py#L7.
