From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hydra-eval-faliures: Print Dependency failures as well as direct failures and update to Python3
Date: Tue, 26 Sep 2017 07:48:55 +0000
Message-ID: <29760.rc140979627@nixpkgs.nixlore.dev>
In-Reply-To: <29760.patch.4dd5ce70102e@nixpkgs.nixlore.dev>
References: <29760@nixpkgs.nixlore.dev> <29760.patch.4dd5ce70102e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29760#discussion_r140979627
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/hydra-eval-failures.py b/maintainers/scripts/hydra-eval-failures.py
> @@ -1,5 +1,5 @@
>  #!/usr/bin/env nix-shell
> -#!nix-shell -i python -p pythonFull pythonPackages.requests pythonPackages.pyquery pythonPackages.click
> +#!nix-shell -i python3 -p python3Full python3Packages.requests python3Packages.pyquery python3Packages.click

`python3.withPackages(ps: with ps; [ requests pyquery click ])`
