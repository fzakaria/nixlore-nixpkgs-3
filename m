From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hydra-check: init at 1.1.1
Date: Fri, 10 Apr 2020 18:30:09 +0000
Message-ID: <84917.rc406885332@nixpkgs.nixlore.dev>
In-Reply-To: <84917.patch.b02211cdc398@nixpkgs.nixlore.dev>
References: <84917@nixpkgs.nixlore.dev> <84917.patch.b02211cdc398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84917#discussion_r406885332
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hydra-check/default.nix b/pkgs/development/python-modules/hydra-check/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    echo -e "\x1b[32m## run black\x1b[0m"
> +    LC_ALL=C black --check $(find -name \*.py)
> +    echo -e "\x1b[32m## run flake8\x1b[0m"
> +    flake8 hydracheck
> +    echo -e "\x1b[32m## run mypy\x1b[0m"
> +    mypy hydracheck
> +  '';
> +}

To conform to [CONTRIBUTING.md#submitting-changes](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md#submitting-changes) please add a meta section with the follow attributes: `description`, `homepage` (can just be repo), `maintainer`, and `license`.
