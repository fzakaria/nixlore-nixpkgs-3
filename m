From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.mlflow: init at 1.4.0
Date: Thu, 05 Dec 2019 00:38:24 +0000
Message-ID: <74091.rc354059088@nixpkgs.nixlore.dev>
In-Reply-To: <74091.rc353995612@nixpkgs.nixlore.dev>
References: <74091@nixpkgs.nixlore.dev> <74091.rc353995612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74091#discussion_r354059088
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

Even if I move out of `python-modules` and use `buildPythonApplication` this is still needed. Without, `gunicorn` will not be able to `import mlflow`, which is necessary.

Note that this is a subtle hack--I'm leveraging https://github.com/NixOS/nixpkgs/blob/731c82a447d916e78f31642ad757a3ce8911f1ea/pkgs/development/interpreters/python/wrap.sh#L52
