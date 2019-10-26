From: "melsigl" <melsigl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.missingno: init at 0.4.2
Date: Sat, 26 Oct 2019 10:51:22 +0000
Message-ID: <71717.rc339295818@nixpkgs.nixlore.dev>
In-Reply-To: <71717.rc337760999@nixpkgs.nixlore.dev>
References: <71717@nixpkgs.nixlore.dev> <71717.rc337760999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71717#discussion_r339295818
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

I found that integrating tests here initiates a snowball effect, where python packages are used for tests that are not (yet) in nixos. Dunno how integrating the tests of this `missingno` package will justify this. Thus, we can either ignore those tests, or alternatively, do not merge this package.
