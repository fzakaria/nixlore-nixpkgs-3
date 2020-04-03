From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kicad-unstable-small: init to build kicad-unstable's base on hydra
Date: Fri, 03 Apr 2020 15:28:23 +0000
Message-ID: <82634.rc403086621@nixpkgs.nixlore.dev>
In-Reply-To: <82634.rc403080903@nixpkgs.nixlore.dev>
References: <82634@nixpkgs.nixlore.dev> <82634.rc403080903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82634#discussion_r403086621
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/kicad/default.nix b/pkgs/applications/science/electronics/kicad/default.nix
> @@ -123,23 +122,33 @@ stdenv.mkDerivation rec {
> [...]
> +    # kicad is cross platform
> +    platforms = stdenv.lib.platforms.all;
> +    # despite that, nipkgs' wxGTK for darwin is "wxmac"
> +    # and wxPython_4_0 does not account for this
> +    # adjusting this package to downgrade to python2Packages.wxPython (wxPython 3),
> +    # seems like more trouble than fixing wxPython_4_0 would be
> +    # additionally, libngspice is marked as linux only, though it should support darwin
> +    broken = stdenv.isDarwin;

tag @tbenst since `wxPython_4_0` should support darwin, but doesn't use wxmac (and no maintainer is listed in the package)
and @bgamari since `libngspice` seems like [it should](https://github.com/imr/ngspice/blob/master/build-for-mac-os.sh) support darwin as well
