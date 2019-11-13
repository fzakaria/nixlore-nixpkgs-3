From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add checkPhase for pipenv
Date: Wed, 13 Nov 2019 18:07:25 +0000
Message-ID: <73349.rc345915606@nixpkgs.nixlore.dev>
In-Reply-To: <73349.patch.ea59174c30c2@nixpkgs.nixlore.dev>
References: <73349@nixpkgs.nixlore.dev> <73349.patch.ea59174c30c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73349#discussion_r345915606
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pipenv/default.nix b/pkgs/development/tools/pipenv/default.nix
> @@ -39,7 +39,11 @@ in buildPythonApplication rec {
>  
>    propagatedBuildInputs = runtimeDeps;
>  
> -  doCheck = false;
> +  doCheck = true;
> +  checkPhase = ''
> +    export HOME=$PWD

I'd do `export HOME=$(mktemp -d)` instead so the build directory doesn't get polluted
