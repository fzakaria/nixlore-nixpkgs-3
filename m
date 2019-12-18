From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.haas-nabucasa: init at 0.29
Date: Wed, 18 Dec 2019 17:09:20 +0000
Message-ID: <75876.rc359465154@nixpkgs.nixlore.dev>
In-Reply-To: <75876.patch.f508ae5a1920@nixpkgs.nixlore.dev>
References: <75876@nixpkgs.nixlore.dev> <75876.patch.f508ae5a1920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75876#discussion_r359465154
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/snitun/default.nix b/pkgs/development/python-modules/snitun/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [ attrs cryptography async-timeout ];
> +
> +  checkInputs = [ pytest pytest-aiohttp ];
> +
> +  checkPhase = ''
> +    ${python.interpreter} -m pytest tests/

the pytest package also exports an executable that you can call as well
```suggestion
    pytest tests/
```
