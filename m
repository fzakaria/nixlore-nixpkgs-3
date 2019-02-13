From: "smaret" <smaret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pythonPackages.aplpy: init at 2.0.3
Date: Wed, 13 Feb 2019 15:49:56 +0000
Message-ID: <55711.rc256457417@nixpkgs.nixlore.dev>
In-Reply-To: <55711.rc256454076@nixpkgs.nixlore.dev>
References: <55711@nixpkgs.nixlore.dev> <55711.rc256454076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55711#discussion_r256457417
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aplpy/default.nix b/pkgs/development/python-modules/aplpy/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +, reproject
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "aplpy";
> +  version = "2.0rc2";
> +
> +  doCheck = false; # the tests requires several pytest plugins that are not in nixpkgs

From the build log:
```
RuntimeError: Test dependencies are missing. You should install the 'pytest-astropy' package.
builder for '/nix/store/12ni7z8piw98wqjmjjyvcldf20xwzm2g-python3.7-aplpy-2.0rc2.drv' failed with exit code 1
error: build of '/nix/store/12ni7z8piw98wqjmjjyvcldf20xwzm2g-python3.7-aplpy-2.0rc2.drv' failed
```
