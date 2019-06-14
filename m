From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.toggl-cli: init at 2.1.0 (and its dependencies)
Date: Fri, 14 Jun 2019 01:23:40 +0000
Message-ID: <63092.rc293632032@nixpkgs.nixlore.dev>
In-Reply-To: <63092.r249673428@nixpkgs.nixlore.dev>
References: <63092@nixpkgs.nixlore.dev> <63092.r249673428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63092#discussion_r293632032
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/togglCli/default.nix b/pkgs/development/python-modules/togglCli/default.nix
> @@ -0,0 +1,40 @@
> +{ stdenv, buildPythonPackage, fetchPypi, pythonPackages }:
> +
> +
> +buildPythonPackage rec {
> +  pname = "togglCli";
> +  version = "2.1.0";
> +

```suggestion

  disabled = pythonOlder "3.5";
```

See https://github.com/AuHau/toggl-cli/blob/master/setup.cfg#L10.
