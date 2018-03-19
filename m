From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.Pyomo: init at 5.4.3
Date: Mon, 19 Mar 2018 12:56:49 +0000
Message-ID: <37372.rc175424106@nixpkgs.nixlore.dev>
In-Reply-To: <37372.rc175419928@nixpkgs.nixlore.dev>
References: <37372@nixpkgs.nixlore.dev> <37372.rc175419928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37372#discussion_r175424106
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyutilib/default.nix b/pkgs/development/python-modules/pyutilib/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "PyUtilib";
> +  name = "${pname}-${version}";
> +  version = "5.6.2";
> +
> +  propagatedBuildInputs = [ nose six ];

Moving `nose` to `checkInputs` make the build fail:
```
Collecting nose (from PyUtilib==5.6.2)
  Could not find a version that satisfies the requirement nose (from PyUtilib==5.6.2) (from versions: )
No matching distribution found for nose (from PyUtilib==5.6.2)
builder for '/nix/store/z2b5nxy01cdns11kk8dhp1idraars3lc-python3.6-PyUtilib-5.6.2.drv' failed with exit code 1
error: build of '/nix/store/z2b5nxy01cdns11kk8dhp1idraars3lc-python3.6-PyUtilib-5.6.2.drv' failed
```
