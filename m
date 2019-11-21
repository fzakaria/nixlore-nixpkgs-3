From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] virt-manager: use setupPyGlobalFlags
Date: Thu, 21 Nov 2019 08:13:24 +0000
Message-ID: <73813.rc348943001@nixpkgs.nixlore.dev>
In-Reply-To: <73813.patch.22a050ff5edb@nixpkgs.nixlore.dev>
References: <73813@nixpkgs.nixlore.dev> <73813.patch.22a050ff5edb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73813#discussion_r348943001
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/virt-manager/default.nix b/pkgs/applications/virtualization/virt-manager/default.nix
> @@ -9,10 +9,6 @@
> [...]
>  with stdenv.lib;
>  
> -# TODO: remove after there's support for setupPyDistFlags
> -let
> -  setuppy = ../../../development/interpreters/python/run_setup.py;
> -in
>  python3Packages.buildPythonApplication rec {
>    name = "virt-manager-${version}";

if you need to edit again, you could rename name to pname and discard the version suffix.
