From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.scipy: 1.3.3 -> 1.4.1 enable tests use github src
Date: Wed, 01 Jan 2020 04:42:22 +0000
Message-ID: <76755.rc362302528@nixpkgs.nixlore.dev>
In-Reply-To: <76755.patch.2deef1594d9e@nixpkgs.nixlore.dev>
References: <76755@nixpkgs.nixlore.dev> <76755.patch.2deef1594d9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76755#discussion_r362302528
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scipy/default.nix b/pkgs/development/python-modules/scipy/default.nix
> @@ -1,31 +1,48 @@
> [...]
>    pname = "scipy";
> -  version = "1.3.3";
> +  version = "1.4.1";
>  
> -  src = fetchPypi {
> -    inherit pname version;
> -    sha256 = "64bf4e8ae0db2d42b58477817f648d81e77f0b381d0ea4427385bba3f959380a";
> +  src = fetchFromGitHub {

This breaks eval for `python2Packages.scipy`:
https://github.com/NixOS/nixpkgs/blob/286450b33528d951959a7cc5d085c266e3a5b043/pkgs/top-level/python-packages.nix#L5161-L5164
