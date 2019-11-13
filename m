From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add checkPhase for pipenv
Date: Wed, 13 Nov 2019 15:37:16 +0000
Message-ID: <73349.rc345830233@nixpkgs.nixlore.dev>
In-Reply-To: <73349.patch.ea59174c30c2@nixpkgs.nixlore.dev>
References: <73349@nixpkgs.nixlore.dev> <73349.patch.ea59174c30c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73349#discussion_r345830233
X-GitHub-Login: FRidh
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
> +    $out/bin/pipenv install ${fetchPypi {pname="pyjokes"; version="0.6.0"; sha256="08860eedb78cbfa4618243c8db088f21c39823ece1fdaf0133e52d9c56e981a5";} }

Could you replace the whole `${fetchPypi ...}` part with `${wheel.src}`. For that one we already have all the meta set up.
