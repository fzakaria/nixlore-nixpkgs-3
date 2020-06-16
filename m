From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] python3Packages.ihatemoney: 4.1 -> 4.2
Date: Tue, 16 Jun 2020 21:26:34 +0000
Message-ID: <85023.rc441151868@nixpkgs.nixlore.dev>
In-Reply-To: <85023.patch.a71acfeb0bab@nixpkgs.nixlore.dev>
References: <85023@nixpkgs.nixlore.dev> <85023.patch.a71acfeb0bab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85023#discussion_r441151868
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/debts/default.nix b/pkgs/development/python-modules/debts/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  propagatedBuildInputs = [ jinja2 ];
> +
> +  # for some reason tests only work if the module is properly installed
> +  doCheck = false;
> +  postInstall = ''
> +    rm -r debts
> +    export PYTHONPATH=$out/${python.sitePackages}:$PYTHONPATH
> +    python nix_run_setup test

Why `postInstall`? Seems like this should be `checkPhase`. Note that the python `checkPhase` is actually `installCheckPhase`, so its always run after installation.
