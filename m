From: "averelld" <averelld@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add x2goserver module
Date: Sat, 27 Jul 2019 23:56:07 +0000
Message-ID: <65283.rc307980884@nixpkgs.nixlore.dev>
In-Reply-To: <65283.rc307962855@nixpkgs.nixlore.dev>
References: <65283@nixpkgs.nixlore.dev> <65283.rc307962855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65283#discussion_r307980884
X-GitHub-Login: averelld
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/x2goserver/default.nix b/pkgs/applications/networking/remote/x2goserver/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +let binaryDeps = [
> +  perl which nx-libs utillinux coreutils glibc.bin gawk gnused gnugrep
> +  findutils nettools iproute bc procps psmisc lsof pwgen openssh sshfs
> +  xorg.xauth xorg.xinit xorg.xrandr xorg.xmodmap xorg.xwininfo xorg.fontutil
> +  xorg.xkbcomp xorg.setxkbmap
> +]; in
> +stdenv.mkDerivation rec {
> +  name = "x2goserver-${version}";

Fixed.
