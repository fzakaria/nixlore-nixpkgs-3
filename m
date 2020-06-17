From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] python3Packages.ihatemoney: 4.1 -> 4.2
Date: Wed, 17 Jun 2020 17:22:42 +0000
Message-ID: <85023.rc441706208@nixpkgs.nixlore.dev>
In-Reply-To: <85023.rc441151868@nixpkgs.nixlore.dev>
References: <85023@nixpkgs.nixlore.dev> <85023.rc441151868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85023#discussion_r441706208
X-GitHub-Login: symphorien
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

Oh I didn't know checkPhase was after installPhase for python packages. I reworked this.
