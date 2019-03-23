From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.zeep: Enable test suite for Python 3
Date: Sat, 23 Mar 2019 02:00:55 +0000
Message-ID: <58154.rc268377714@nixpkgs.nixlore.dev>
In-Reply-To: <58154.patch.a162d40806b1@nixpkgs.nixlore.dev>
References: <58154@nixpkgs.nixlore.dev> <58154.patch.a162d40806b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58154#discussion_r268377714
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aioresponses/default.nix b/pkgs/development/python-modules/aioresponses/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  disabled = !(pythonAtLeast "3.5");
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0ii1jiwb8qa2y8cqa1zqn7mjax9l8bpf16k4clv616mxw1l0bvs6";
> +  };
> +
> +  buildInputs = [ pbr aiohttp ddt asynctest pytest_3 ];

```suggestion
  nativeBuildInputs = [ 
    pbr
  ];
  
  propagatedBuildInputs = [
    aiohttp
  ];
  
  checkInputs = [
    asynctest
    ddt
    pytest_3
  ];
```

`setup_requires` are usually `nativeBuildInputs` because they're a build-time dep.
Any dep that's needed for the checkPhase should be a `checkInputs`. 
They get added to `nativeBuildInputs` when `doCheck = true;` (default in buildPython*)

And we must propagate `aiohttp` because it's needed at runtime.
