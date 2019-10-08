From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] gaia: init at 2.4.5
Date: Tue, 08 Oct 2019 07:33:46 +0000
Message-ID: <70372.rc332369477@nixpkgs.nixlore.dev>
In-Reply-To: <70372.rc331693792@nixpkgs.nixlore.dev>
References: <70372@nixpkgs.nixlore.dev> <70372.rc331693792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70372#discussion_r332369477
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gaia/default.nix b/pkgs/development/libraries/gaia/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +    ++ lib.optionals (assertsSupport) [ "--with-asserts" ]
> +    ++ lib.optionals (cyclopsSupport) [ "--with-cyclops" ]
> +  ;
> +  # only gaiafusion is a python executable that needs patchShebangs
> +  postInstall = (if pythonSupport then ''
> +    # We can't use patchShebangs because it will use bare bones $python/bin/python
> +    # and we need a python environment with pyyaml
> +    wrapProgram $out/bin/gaiafusion --prefix PYTHONPATH : $out/${python.sitePackages}:${pythonEnv}/${python.sitePackages}

I see. Thanks for the patch! I've applied a version of mine to the branch and pushed the changes. The only differences are that I used `lib.optionals` and other styles of writing we are do not agree on :smile:.
