From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pywick: init at 0.5.6
Date: Fri, 14 Feb 2020 07:04:16 +0000
Message-ID: <78733.rc379276907@nixpkgs.nixlore.dev>
In-Reply-To: <78733.patch.e92393e52341@nixpkgs.nixlore.dev>
References: <78733@nixpkgs.nixlore.dev> <78733.patch.e92393e52341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78733#discussion_r379276907
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hickle/default.nix b/pkgs/development/python-modules/hickle/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    substituteInPlace requirements_test.txt \
> +      --replace 'astropy<3.1;' 'astropy;' --replace 'astropy<3.0;' 'astropy;'
> +  '';
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1d1qj3yl7635lgkqacz9r8fyhv71396l748ww4wy05ibpignjm2x";
> +  };

generally goes pname, version, src, postPatch
```
ldPythonPackage rec {
  pname   = "hickle";
  version = "3.4.5";

  src = fetchPypi {
    inherit pname version;
    sha256 = "1d1qj3yl7635lgkqacz9r8fyhv71396l748ww4wy05ibpignjm2x";
  };

  postPatch = ''
    substituteInPlace requirements_test.txt \
      --replace 'astropy<3.1;' 'astropy;' --replace 'astropy<3.0;' 'astropy;'
  '';
```
