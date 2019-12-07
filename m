From: "ersinakinci" <ersinakinci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.mapbox: init at 0.18.0
Date: Sat, 07 Dec 2019 16:10:54 +0000
Message-ID: <75127.rc355129695@nixpkgs.nixlore.dev>
In-Reply-To: <75127.rc355085174@nixpkgs.nixlore.dev>
References: <75127@nixpkgs.nixlore.dev> <75127.rc355085174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75127#discussion_r355129695
X-GitHub-Login: ersinakinci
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

@jonringer I appreciate the help! But why doesn't `pytestCheckHook` automatically get run during the build phase? [It's (barely) documented in the manual](https://nixos.org/nixpkgs/manual/#python) under section "15.17.2.2.7. Setup hooks": "The following are setup hooks specifically for Python packages. Most of these are used in buildPythonPackage...pytestCheckHook to run tests with pytest."
