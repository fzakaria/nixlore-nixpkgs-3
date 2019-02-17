From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPythonPackage: initial support for PEP 517
Date: Sun, 17 Feb 2019 20:28:37 +0000
Message-ID: <55962.rc257521648@nixpkgs.nixlore.dev>
In-Reply-To: <55962.patch.d3e0584bf43e@nixpkgs.nixlore.dev>
References: <55962@nixpkgs.nixlore.dev> <55962.patch.d3e0584bf43e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55962#discussion_r257521648
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/build-python-package-pyproject.nix b/pkgs/development/interpreters/python/build-python-package-pyproject.nix
> @@ -0,0 +1,37 @@
> [...]
> +    runHook postBuild
> +  '';
> +
> +  doCheck = attrs.doCheck or true;
> +
> +  installCheckPhase = attrs.checkPhase or ''
> +    runHook preCheck
> +    ${python.interpreter} -m unittest discover

Perhaps better to exit with a non-zero status and require a `checkPhase` to be passed in.
