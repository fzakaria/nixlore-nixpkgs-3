From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.itanium_demangler: init at 1.0
Date: Tue, 10 Sep 2019 20:36:06 +0000
Message-ID: <68425.rc322949730@nixpkgs.nixlore.dev>
In-Reply-To: <68425.patch.3d61319e3f76@nixpkgs.nixlore.dev>
References: <68425@nixpkgs.nixlore.dev> <68425.patch.3d61319e3f76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68425#discussion_r322949730
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/itanium_demangler/default.nix b/pkgs/development/python-modules/itanium_demangler/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +, fetchFromGitHub
> +, lib
> +, pytest
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "itanium_demangler";
> +  version = "1.0";

the version should really match a version that the upstream repo has actually cut. Since this repo just has a few commits but no tags/releases, you would want to use "unstable-${date of commit}".
```suggestion
  version = "unstable-2018-10-28";
```
However, since they pushed it to pypi at version 1.0, im fine with this as well:
```suggestion
  version = "1.0"; # pulled from pypi version
```
just to describe why it's different from the expected norm
