From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.typeguard: init at 2.3.1
Date: Thu, 20 Apr 2017 06:46:03 +0000
Message-ID: <25040.rc112376413@nixpkgs.nixlore.dev>
In-Reply-To: <25040.patch.c1e45e817dec@nixpkgs.nixlore.dev>
References: <25040@nixpkgs.nixlore.dev> <25040.patch.c1e45e817dec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25040#discussion_r112376413
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -23151,6 +23151,26 @@ in {
> [...]
> +
> +    src = pkgs.fetchurl {
> +      url = "mirror://pypi/t/typeguard/${name}.tar.gz";
> +      sha256 = "0l3pih5ca469v7if255h5rqymirsw46bi6s7p885jxhq1gv6cfpk";
> +    };
> +
> +    propagatedBuildInputs = with self; [
> +      setuptools_scm

this is typically only a build-time dependency and not a run-time dependency.
