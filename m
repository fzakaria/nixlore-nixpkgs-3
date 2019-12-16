From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.mlflow: init at 1.4.0
Date: Mon, 16 Dec 2019 00:02:23 +0000
Message-ID: <74091.rc358017168@nixpkgs.nixlore.dev>
In-Reply-To: <74091.rc353995612@nixpkgs.nixlore.dev>
References: <74091@nixpkgs.nixlore.dev> <74091.rc353995612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74091#discussion_r358017168
X-GitHub-Login: jonringer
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

another option would be to have something like a `mflow-server` package outside of python-modules which then does gunicorn + mlflow logic
