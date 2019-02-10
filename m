From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pybind11: init at 2.2.4
Date: Sun, 10 Feb 2019 10:21:39 +0000
Message-ID: <54888.rc255331477@nixpkgs.nixlore.dev>
In-Reply-To: <54888.rc254665314@nixpkgs.nixlore.dev>
References: <54888@nixpkgs.nixlore.dev> <54888.rc254665314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54888#discussion_r255331477
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pybind11/default.nix b/pkgs/development/python-modules/pybind11/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +
> +  meta = {
> +    homepage = https://github.com/pybind/pybind11;
> +    description = "Seamless operability between C++11 and Python";
> +    longDescription = ''
> +      Pybind11 is a lightweight header-only library that exposes
> +      C++ types in Python and vice versa, mainly to create Python
> +      bindings of existing C++ code.

I check the official documentation again and the python extension can also be used in the second use case through python instead of CMake.

As the package still includes the header, the simplest use case would look something like this:
```bash
c++ -O3 -Wall -shared -std=c++11 -fPIC `python3 -m pybind11 --includes` example.cpp -o example`python3-config --extension-suffix`
```
As a result pybind11 can easily be used with ```setuptools``` (see [example](https://github.com/pybind/python_example)) with full PyPi support.
