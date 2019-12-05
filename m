From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.mlflow: init at 1.4.0
Date: Thu, 05 Dec 2019 03:18:00 +0000
Message-ID: <74091.rc354093896@nixpkgs.nixlore.dev>
In-Reply-To: <74091.rc353993328@nixpkgs.nixlore.dev>
References: <74091@nixpkgs.nixlore.dev> <74091.rc353993328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74091#discussion_r354093896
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

definitely, here's a basic one: https://gist.github.com/tbenst/e793704190322915e9641c64351322a2

Essentially, I use mlflow to track model performance (similar to tensorboard if you're familiar) and store model parameters. I have a box on aws running `mlflow server`, and then use `mlflow` in local python scripts to log to the server.

Really appreciate all of your help!
