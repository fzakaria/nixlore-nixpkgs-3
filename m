From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Python: merge expressions of interpreters
Date: Thu, 03 Jan 2019 07:26:09 +0000
Message-ID: <53123.rc244924135@nixpkgs.nixlore.dev>
In-Reply-To: <53123.rc244846036@nixpkgs.nixlore.dev>
References: <53123@nixpkgs.nixlore.dev> <53123.rc244846036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53123#discussion_r244924135
X-GitHub-Login: FRidh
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

I'm not sure yet. I suppose ideally we don't mix build and non-build packages in the same set. `bootstrapped-pip` is only used for building; using that one can build a `pip` for during run-time. At the same time, `setuptools`, we do include as run-time dependency.
