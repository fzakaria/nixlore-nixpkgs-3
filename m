From: "melsigl" <melsigl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.missingno: init at 0.4.2
Date: Mon, 28 Oct 2019 09:05:13 +0000
Message-ID: <71717.rc339456108@nixpkgs.nixlore.dev>
In-Reply-To: <71717.rc337760999@nixpkgs.nixlore.dev>
References: <71717@nixpkgs.nixlore.dev> <71717.rc337760999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71717#discussion_r339456108
X-GitHub-Login: melsigl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/missingno/default.nix b/pkgs/development/python-modules/missingno/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +, seaborn
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "missingno";
> +  version = "0.4.2";
> +
> +  src = fetchPypi {

Ah ok. Naively I did assume that we have to run all tests. According to this packages' [contributing guidelines](https://github.com/ResidentMario/missingno/blob/0.4.2/CONTRIBUTING.md) there are two types of tests. Namely the visualizing tests `tests/viz_tests.py` and utility tests `tests/util_tests.py.` 
For those viz-tests additional data is needed, which is loaded via quilt - a data versioning system for AWS. However, this quilt is not in nixos as some other dependencies of quilt are also not in nixos.
Long story short: sure, we can only do the utility tests as you suggested.
