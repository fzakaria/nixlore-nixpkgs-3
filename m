From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.testing-postgresql: init at unstable-2017-10-31
Date: Sat, 30 Nov 2019 02:15:34 +0000
Message-ID: <74716.rc352262405@nixpkgs.nixlore.dev>
In-Reply-To: <74716@nixpkgs.nixlore.dev>
References: <74716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74716#discussion_r352262405
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scramp/default.nix b/pkgs/development/python-modules/scramp/default.nix
> @@ -0,0 +1,27 @@
> +{ lib, buildPythonPackage, fetchFromGitHub, pytest }:
> +
> +buildPythonPackage rec {
> +  pname = "scramp";
> +  version = "1.1.0";

```suggestion
  version = "1.1.0";
  disabled = isPy27;
```

to avoid:
```
  Processing ./scramp-1.1.0-py2-none-any.whl
  ERROR: Package 'scramp' requires a different Python: 2.7.17 not in '>=3.5'
```
