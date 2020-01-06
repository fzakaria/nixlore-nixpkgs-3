From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.mlflow: init at 1.4.0
Date: Mon, 06 Jan 2020 23:56:17 +0000
Message-ID: <74091.rc363537945@nixpkgs.nixlore.dev>
In-Reply-To: <74091.rc353995612@nixpkgs.nixlore.dev>
References: <74091@nixpkgs.nixlore.dev> <74091.rc353995612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74091#discussion_r363537945
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mlflow/default.nix b/pkgs/development/python-modules/mlflow/default.nix
> @@ -0,0 +1,98 @@
> [...]
> +        sys.exit(run())
> +    '';
> +
> +    postInstall = ''
> +      gpath=$out/bin/gunicornMlflow
> +      cp ${gunicornScript} $gpath
> +      chmod 555 $gpath
> +  '';

now implemented
