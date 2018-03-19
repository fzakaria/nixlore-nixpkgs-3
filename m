From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.Pyomo: init at 5.4.3
Date: Mon, 19 Mar 2018 12:55:14 +0000
Message-ID: <37372.rc175423727@nixpkgs.nixlore.dev>
In-Reply-To: <37372.rc175419789@nixpkgs.nixlore.dev>
References: <37372@nixpkgs.nixlore.dev> <37372.rc175419789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37372#discussion_r175423727
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyutilib/default.nix b/pkgs/development/python-modules/pyutilib/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  propagatedBuildInputs = [ nose six ];
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "17rynkkq728b7iy65m2rz9gcycipk0r8xiplfb5lvg5l27zm52gv";
> +  };
> +
> +  doCheck = false;

because tests are failing:
```
writing manifest file 'PyUtilib.egg-info/SOURCES.txt'
running build_ext
error: [Errno 2] No such file or directory: 'test/config1.out'
builder for '/nix/store/sknnjb4x0fcyszrwpspzy6axjdhlmzkc-python3.6-PyUtilib-5.6.2.drv' failed with exit code 1
error: build of '/nix/store/sknnjb4x0fcyszrwpspzy6axjdhlmzkc-python3.6-PyUtilib-5.6.2.drv' failed
```
