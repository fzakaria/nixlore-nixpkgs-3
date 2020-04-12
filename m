From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hydra-check: init at 1.1.1
Date: Sun, 12 Apr 2020 20:52:10 +0000
Message-ID: <84917.rc407250754@nixpkgs.nixlore.dev>
In-Reply-To: <84917.rc407232162@nixpkgs.nixlore.dev>
References: <84917@nixpkgs.nixlore.dev> <84917.rc407232162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84917#discussion_r407250754
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hydra-check/default.nix b/pkgs/development/python-modules/hydra-check/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  checkPhase = ''
> +    echo -e "\x1b[32m## run black\x1b[0m"
> +    LC_ALL=C black --check $(find -name \*.py)
> +    echo -e "\x1b[32m## run flake8\x1b[0m"
> +    flake8 hydracheck
> +    echo -e "\x1b[32m## run mypy\x1b[0m"
> +    mypy hydracheck
> +  '';

i agree with black and flake8 but mypy seems to also check type hints. It might be useful to include it in case something changes with the next python version, no?
