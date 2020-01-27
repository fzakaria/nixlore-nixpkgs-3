From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amdgpu-fan: init at 0.0.6
Date: Mon, 27 Jan 2020 22:04:33 +0000
Message-ID: <78474.rc371508592@nixpkgs.nixlore.dev>
In-Reply-To: <78474.patch.464f70750480@nixpkgs.nixlore.dev>
References: <78474@nixpkgs.nixlore.dev> <78474.patch.464f70750480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78474#discussion_r371508592
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/amdgpu-fan/default.nix b/pkgs/development/python-modules/amdgpu-fan/default.nix
> @@ -0,0 +1,28 @@
> +{ stdenv, buildPythonPackage, fetchFromGitHub, numpy, pyyaml, setuptools }:
> +
> +buildPythonPackage rec {
> +  pname = "amdgpu-fan";
> +  version = "0.0.6";
> +

this still needs an entry in `python-modules`, which will create a python package.

The `all-packages` entry just chooses an interpreter version and makes it into a stand alone application
