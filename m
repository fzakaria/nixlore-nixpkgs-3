From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hydra-check: init at 1.1.1
Date: Sun, 12 Apr 2020 17:59:20 +0000
Message-ID: <84917.rc407232221@nixpkgs.nixlore.dev>
In-Reply-To: <84917.patch.b02211cdc398@nixpkgs.nixlore.dev>
References: <84917@nixpkgs.nixlore.dev> <84917.patch.b02211cdc398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84917#discussion_r407232221
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hydra-check/default.nix b/pkgs/development/python-modules/hydra-check/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    echo -e "\x1b[32m## run flake8\x1b[0m"
> +    flake8 hydracheck
> +    echo -e "\x1b[32m## run mypy\x1b[0m"
> +    mypy hydracheck
> +  '';
> +
> +  meta = with lib;{
> +    homepage = https://github.com/nix-community/hydra-check;

```suggestion
    homepage = "https://github.com/nix-community/hydra-check";
```
Quote for https://github.com/NixOS/rfcs/pull/45
