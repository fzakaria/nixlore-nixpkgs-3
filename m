From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.connexion
Date: Fri, 21 Dec 2018 18:16:44 +0000
Message-ID: <52580.rc243655322@nixpkgs.nixlore.dev>
In-Reply-To: <52580.patch.2437ecacce6a@nixpkgs.nixlore.dev>
References: <52580@nixpkgs.nixlore.dev> <52580.patch.2437ecacce6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52580#discussion_r243655322
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/connexion/default.nix b/pkgs/development/python-modules/connexion/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  propagatedBuildInputs = [ aiohttp aiohttp-jinja2 ujson gevent jsonschema clickclick pyyaml openapi-spec-validator inflection requests flask swagger-ui-bundle ];
> +
> +  checkPhase = ''
> +    py.test
> +  '';
> +
> +  # 2 upstream tests fail
> +  doCheck = false;

Couldn't we skip those failing tests in the `pytest` invocation?

Like 
```
pytest -k 'not testname and not testname'
```
