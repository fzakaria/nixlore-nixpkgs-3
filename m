From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vdr-xineliboutput fix build and 2.1.0 -> 2.2.0
Date: Sun, 22 Mar 2020 16:45:05 +0000
Message-ID: <83129.rc396114974@nixpkgs.nixlore.dev>
In-Reply-To: <83129.patch.b7dad4977cd0@nixpkgs.nixlore.dev>
References: <83129@nixpkgs.nixlore.dev> <83129.patch.b7dad4977cd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83129#discussion_r396114974
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/vdr/xineliboutput/default.nix b/pkgs/applications/video/vdr/xineliboutput/default.nix
> @@ -1,10 +1,10 @@
> [...]
>  , libav, libcap, libvdpau
> -, xineLib, libjpeg, libextractor, mesa, libGLU
> +, xineLib, libjpeg, libextractor, libglvnd, libGLU
>  , libX11, libXext, libXrender, libXrandr
>  , makeWrapper
>  }: let
> -  name = "vdr-xineliboutput-2.1.0";
> +  name = "vdr-xineliboutput-2.2.0";

Let's break this up into `pname` and `version` in the derivation. This is the new standard.
