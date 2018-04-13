From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] i3pystatus: 3.35 -> unstable
Date: Fri, 13 Apr 2018 13:39:44 +0000
Message-ID: <38738.rc181390790@nixpkgs.nixlore.dev>
In-Reply-To: <38738.patch.493ef304a059@nixpkgs.nixlore.dev>
References: <38738@nixpkgs.nixlore.dev> <38738.patch.493ef304a059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38738#discussion_r181390790
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/i3/pystatus.nix b/pkgs/applications/window-managers/i3/pystatus.nix
> @@ -1,14 +1,17 @@
> -{ stdenv, fetchurl, libpulseaudio, python3Packages, extraLibs ? [] }:
> +{ stdenv, fetchFromGitHub, libpulseaudio, python3Packages, extraLibs ? [] }:
>  
>  python3Packages.buildPythonApplication rec {
>    name = "${pname}-${version}";
> -  version = "3.35";
> +  version = "2018-04-11-unstable";

Please switch order of "unstable" and the date.
Also add a comment that they're using a rolling release model and link to https://github.com/enkore/i3pystatus/issues/584.
