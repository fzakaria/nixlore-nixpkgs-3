From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Python: merge expressions of interpreters
Date: Wed, 02 Jan 2019 20:45:07 +0000
Message-ID: <53123.rc244849067@nixpkgs.nixlore.dev>
In-Reply-To: <53123.rc244846036@nixpkgs.nixlore.dev>
References: <53123@nixpkgs.nixlore.dev> <53123.rc244846036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53123#discussion_r244849067
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bootstrapped-pip/default.nix b/pkgs/development/python-modules/bootstrapped-pip/default.nix
> @@ -42,7 +42,7 @@ in stdenv.mkDerivation rec {
>    installPhase = ''
>  
>      # install pip binary
> -    echo '#!${python.interpreter}' > $out/bin/pip
> +    echo '#!${python.pythonForBuild.interpreter}' > $out/bin/pip

Yeah this looks like a mistake. Maybe a this a holdover from `crossPython` being renamed?
