From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.mlflow: init at 1.4.0
Date: Thu, 05 Dec 2019 03:23:51 +0000
Message-ID: <74091.rc354095015@nixpkgs.nixlore.dev>
In-Reply-To: <74091.rc353993328@nixpkgs.nixlore.dev>
References: <74091@nixpkgs.nixlore.dev> <74091.rc353993328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74091#discussion_r354095015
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

should also mention that databricks-cli is only needed for using their SaaS offering of `mlflow server`. I don't use this, so at least as far as I'm concerned could just remove the import, but thought I'd leave it in in case another nix user wants it + only have goodwill towards DataBricks for open-sourcing everything.
