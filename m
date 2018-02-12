From: "ciderale" <ciderale@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graph-tool: 2.16 -> 2.26
Date: Mon, 12 Feb 2018 20:40:14 +0000
Message-ID: <34864.rc167679555@nixpkgs.nixlore.dev>
In-Reply-To: <34864.rc167488003@nixpkgs.nixlore.dev>
References: <34864@nixpkgs.nixlore.dev> <34864.rc167488003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34864#discussion_r167679555
X-GitHub-Login: ciderale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/graph-tool/2.x.x.nix b/pkgs/development/python-modules/graph-tool/2.x.x.nix
> @@ -1,11 +1,13 @@
> [...]
> +gobjectIntrospection, pygobject3, gtk3, matplotlib, ncurses }:
>  
>  stdenv.mkDerivation rec {
> -  version = "2.16";
> +  version = "2.26";
>    name = "${python.libPrefix}-graph-tool-${version}";
>  
> +  pythonModule = python;

Thanks a lot for the quick feedback. I did try `buildPythonPackage` earlier, but I did not know about `format = "other"`. With the additional `format` attribute it works. I only retested on OSX/Py3k tough as the compilation takes ages and I don't think that change will have an effect on the other combination, or will it?
