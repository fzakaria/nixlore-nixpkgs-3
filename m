From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.python-irodsclient: init at 0.8.2
Date: Mon, 17 Feb 2020 03:39:14 +0000
Message-ID: <79275.rc379973837@nixpkgs.nixlore.dev>
In-Reply-To: <79275.patch.68a98baf2dd2@nixpkgs.nixlore.dev>
References: <79275@nixpkgs.nixlore.dev> <79275.patch.68a98baf2dd2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79275#discussion_r379973837
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-irodsclient/default.nix b/pkgs/development/python-modules/python-irodsclient/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  patchPhase = ''
> +    substituteInPlace setup.py --replace "'xmlrunner>=1.7.7'" ""
> +  '';
> +  
> +  propagatedBuildInputs = [ prettytable six ];
> +  
> +  # Test depends on existing iRODS installation
> +  doCheck = false;

"in lieu" of tests, please do
```suggestion
  doCheck = false;
  pythonImportsCheck = [ "irods" ];
```
