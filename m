From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.zeep: Enable test suite for Python 3
Date: Sat, 23 Mar 2019 22:48:11 +0000
Message-ID: <58154.rc268412050@nixpkgs.nixlore.dev>
In-Reply-To: <58154.rc268386489@nixpkgs.nixlore.dev>
References: <58154@nixpkgs.nixlore.dev> <58154.rc268386489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58154#discussion_r268412050
X-GitHub-Login: rvl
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

Yes. For a start, the package setup.py tests_requires say 3.1.3, which is a big hint. And if I "jailbreak" that dependency and use pytest 4 then all the tests fail.
