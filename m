From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.ps_mem: init at 3.9
Date: Sat, 17 Jun 2017 08:44:09 +0000
Message-ID: <26655.rc122564365@nixpkgs.nixlore.dev>
In-Reply-To: <26655@nixpkgs.nixlore.dev>
References: <26655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26655#discussion_r122564365
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -8461,6 +8461,19 @@ in {
>      };
>    };
>  
> +  ps_mem = buildPythonPackage rec {

it does not look like a library too me. Can you move it out of `python-packages.nix` into its own directory (ex: `./pkgs/tools/system`) and reference it in `all-packages.nix`.
