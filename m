From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-sam-cli: update cookiecutter version to 1.7.0 since 1.6.0 doesn't exists anymore
Date: Sun, 25 Oct 2020 14:32:46 +0000
Message-ID: <83308.rc511604632@nixpkgs.nixlore.dev>
In-Reply-To: <83308.patch.e266c64453d8@nixpkgs.nixlore.dev>
References: <83308@nixpkgs.nixlore.dev> <83308.patch.e266c64453d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83308#discussion_r511604632
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/aws-sam-cli/default.nix b/pkgs/development/tools/aws-sam-cli/default.nix
> @@ -15,7 +15,7 @@ let
>        });
>  
>        cookiecutter = super.cookiecutter.overridePythonAttrs (oldAttrs: rec {
> -        version = "1.6.0";
> +        version = "1.7.0";
>          src = oldAttrs.src.override {
>            inherit version;
>            sha256 = "0glsvaz8igi2wy1hsnhm9fkn6560vdvdixzvkq6dn20z3hpaa5hk";

You have to change this line too to get the new fixed-output derivation sha.

Then maybe patch the requirements.txt of `aws-sam-cli`
