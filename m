From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.sphinxcontrib-fulltoc: init at 1.2.0
Date: Sat, 30 Nov 2019 02:34:55 +0000
Message-ID: <74346.rc352262993@nixpkgs.nixlore.dev>
In-Reply-To: <74346.patch.3beba4b981d4@nixpkgs.nixlore.dev>
References: <74346@nixpkgs.nixlore.dev> <74346.patch.3beba4b981d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74346#discussion_r352262993
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinxcontrib-fulltoc/default.nix b/pkgs/development/python-modules/sphinxcontrib-fulltoc/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ pbr ];
> +  propagatedBuildInputs = [ sphinx ];
> +
> +  # There are no unit tests
> +  doCheck = false;
> +

in lieu of tests
```suggestion

    #ensure package is able to imported
    pythonImportsCheck = [ "sphinxcontrib.fulltoc" ];

```
