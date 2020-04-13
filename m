From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hydra-check: init at 1.1.1
Date: Mon, 13 Apr 2020 00:29:38 +0000
Message-ID: <84917.rc407271934@nixpkgs.nixlore.dev>
In-Reply-To: <84917.rc407232162@nixpkgs.nixlore.dev>
References: <84917@nixpkgs.nixlore.dev> <84917.rc407232162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84917#discussion_r407271934
X-GitHub-Login: jonringer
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

I think that's fair. But mypy has also know to break some APIs, although I can't think of any in particular.
