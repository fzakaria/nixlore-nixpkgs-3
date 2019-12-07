From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.mapbox: init at 0.18.0
Date: Sat, 07 Dec 2019 00:50:54 +0000
Message-ID: <75127.rc355085174@nixpkgs.nixlore.dev>
In-Reply-To: <75127.patch.e92c8be07b22@nixpkgs.nixlore.dev>
References: <75127@nixpkgs.nixlore.dev> <75127.patch.e92c8be07b22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75127#discussion_r355085174
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mapbox/default.nix b/pkgs/development/python-modules/mapbox/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +, uritemplate
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "mapbox";
> +  version = "0.18.0";
> +
> +  src = fetchPypi {

please check out from github, there's no tests

```
running build_ext

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
```

tests are important to ensure that your package isn't broken by dependency bumps
