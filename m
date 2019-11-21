From: "aske" <aske@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] virt-manager: use setupPyGlobalFlags
Date: Thu, 21 Nov 2019 11:34:56 +0000
Message-ID: <73813.rc349035490@nixpkgs.nixlore.dev>
In-Reply-To: <73813.rc348943001@nixpkgs.nixlore.dev>
References: <73813@nixpkgs.nixlore.dev> <73813.rc348943001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73813#discussion_r349035490
X-GitHub-Login: aske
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

Hm, is there some way to reference `name` to avoid writing `.../${pname}-${version}.tar.gz`?
