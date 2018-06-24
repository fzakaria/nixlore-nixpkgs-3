From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] slurm: 17.11.5 -> 17.11.7, pyslurm: 20180427 -> 20180604
Date: Sun, 24 Jun 2018 22:46:39 +0000
Message-ID: <42536.rc197655378@nixpkgs.nixlore.dev>
In-Reply-To: <42536.rc197653281@nixpkgs.nixlore.dev>
References: <42536@nixpkgs.nixlore.dev> <42536.rc197653281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42536#discussion_r197655378
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyslurm/default.nix b/pkgs/development/python-modules/pyslurm/default.nix
> @@ -1,19 +1,27 @@
> [...]
>  
> +  # Test cases need /etc/slurm/slurm.conf and require a working slurm installation
> +  doCheck = false;
> +
> +  checkInputs = [ nose ];
> +  checkPhase = ''
> +    nosetests -v
> +  '';

You could run such a test, for example, in `nixos/tests/slurm` (assuming that the test suite is included in the `pyslurm` installation).
