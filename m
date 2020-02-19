From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] OSMPythonTools: init at 0.2.6
Date: Wed, 19 Feb 2020 03:22:27 +0000
Message-ID: <80444.rc381058197@nixpkgs.nixlore.dev>
In-Reply-To: <80444.patch.5ccb2e150d85@nixpkgs.nixlore.dev>
References: <80444@nixpkgs.nixlore.dev> <80444.patch.5ccb2e150d85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80444#discussion_r381058197
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/osmpythontools/default.nix b/pkgs/development/python-modules/osmpythontools/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    numpy
> +    pandas
> +    ujson
> +    xarray
> +  ];
> +
> +  patches = [ ./remove-unused-dependency.patch ];
> +

half measure since upstream doesn't have any unit tests :(
```suggestion
  pythonImportsCheck = [
    "OSMPythonTools"
    "OSMPythonTools.api"
    "OSMPythonTools.data"
    "OSMPythonTools.element"
    "OSMPythonTools.nominatim"
    "OSMPythonTools.overpass"
    ];
```

```
running build_ext

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
Finished executing setuptoolsCheckPhase
derivation '/nix/store/an9gln3zivcplvd2y3z74fm3l67rrhz7-python3.7-osmpythontools-0.2.6.drv
```
