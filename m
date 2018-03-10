From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pychart: move to own file
Date: Sat, 10 Mar 2018 10:57:43 +0000
Message-ID: <36732.rc173619127@nixpkgs.nixlore.dev>
In-Reply-To: <36732.patch.f1795e395757@nixpkgs.nixlore.dev>
References: <36732@nixpkgs.nixlore.dev> <36732.patch.f1795e395757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36732#discussion_r173619127
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pychart/default.nix b/pkgs/development/python-modules/pychart/default.nix
> @@ -0,0 +1,20 @@
> +{ stdenv, buildPythonPackage, fetchPypi, isPy27 }:
> +
> +buildPythonPackage rec {
> +  name = "${pname}-${version}";

The `name` attribute is added by `buildPython*` and should therefore be removed.
