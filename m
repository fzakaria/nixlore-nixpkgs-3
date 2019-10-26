From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minc2_simple: init at unstable-2019-11-12
Date: Sat, 26 Oct 2019 18:51:18 +0000
Message-ID: <72038.rc339311429@nixpkgs.nixlore.dev>
In-Reply-To: <72038.patch.a85f8a00199f@nixpkgs.nixlore.dev>
References: <72038@nixpkgs.nixlore.dev> <72038.patch.a85f8a00199f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72038#discussion_r339311429
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/minc2-simple/default.nix b/pkgs/development/python-modules/minc2-simple/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  hdf5, libminc, minc2_simple, minc_tools, mni_autoreg,
> +  cffi, six, numpy, scipy, pytest }:
> +
> +buildPythonPackage rec {
> +  name     = "minc2-simple-${version}";
> +  version  = "2018-12-20";
> +
> +  src = fetchFromGitHub {

instead of having two locations to bump the src, you could just inherit this from minc2_simple
```suggestion
  src = minc2_simple.src;
```
