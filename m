From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solo-python: init at 0.0.15
Date: Thu, 26 Sep 2019 00:21:54 +0000
Message-ID: <69433.rc328391201@nixpkgs.nixlore.dev>
In-Reply-To: <69433.patch.7a5edf07bddb@nixpkgs.nixlore.dev>
References: <69433@nixpkgs.nixlore.dev> <69433.patch.7a5edf07bddb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69433#discussion_r328391201
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/solo-python/default.nix b/pkgs/development/python-modules/solo-python/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  # test failes with:
> +  #
> +  # running build_ext
> +  # Usage: nix_run_setup [OPTIONS] COMMAND [ARGS]...
> +  # Try "nix_run_setup --help" for help.
> +  #
> +  # Error: No such command "test".
> +  doCheck = false;

They don't package their tests are part of the sdist. I would pull from their github, tests are important to make sure the package doesn't get broken when upstream dependencies get updated
