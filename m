From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Guidance for packaging packages providing Python bindings
Date: Thu, 24 May 2018 18:56:24 +0000
Message-ID: <40835.c391822714@nixpkgs.nixlore.dev>
In-Reply-To: <40835@nixpkgs.nixlore.dev>
References: <40835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40835#issuecomment-391822714
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, understandable:

- `stdenv.mkDerivation` is the standard builder. While you can use it for Python stuff, you'll need to do some things manually.
- `buildPythonPackage` is used in case the package is a library or used in a Python environment.
- `buildPythonApplication` is used in case the package is a stand-alone application, i.e., users have no intention of importing provided modules  in a script.
- `toPythonModule` is used to convert a `stdenv.mkDerivation` derivation to `buildPythonPackage`. Primary use case is bindings of packages.
- `toPythonApplication` is to convert a `buildPythonPackage` derivation to `buildPythonApplication`. The primary use case is indeed a package is used as both library and application. In that case it will be added with `buildPythonPackage` in `python-packages.nix` and then `with pythonPackages; toPythonApplication mypkg;` in `all-packages.nix`.
