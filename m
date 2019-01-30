From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.connexion
Date: Wed, 30 Jan 2019 16:35:36 +0000
Message-ID: <52580.rc252336282@nixpkgs.nixlore.dev>
In-Reply-To: <52580.r198177949@nixpkgs.nixlore.dev>
References: <52580@nixpkgs.nixlore.dev> <52580.r198177949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52580#discussion_r252336282
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openapi-spec-validator/default.nix b/pkgs/development/python-modules/openapi-spec-validator/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  checkInputs = [ pytest ];
> +  propagatedBuildInputs = [ jsonschema pyyaml six ];
> +
> +  checkPhase = ''
> +    pytest
> +  '';
> +
> +  # tests fail because of unresolvable network requests

:+1: You can only do networking with localhost within the nix sandbox.

Impure tests like this can always be disabled.
