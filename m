From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] Updates gstreamer and plugins to 1.14.0
Date: Sat, 31 Mar 2018 14:49:35 +0000
Message-ID: <38149.rc178433572@nixpkgs.nixlore.dev>
In-Reply-To: <38149.patch.365640a6f368@nixpkgs.nixlore.dev>
References: <38149@nixpkgs.nixlore.dev> <38149.patch.365640a6f368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38149#discussion_r178433572
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/core/default.nix b/pkgs/development/libraries/gstreamer/core/default.nix
> @@ -16,31 +16,34 @@ stdenv.mkDerivation rec {
> [...]
>    postInstall = ''
>      for prog in "$dev/bin/"*; do
>          wrapProgram "$prog" --suffix GST_PLUGIN_SYSTEM_PATH : "\$(unset _tmp; for profile in \$NIX_PROFILES; do _tmp="\$profile/lib/gstreamer-1.0''$\{_tmp:+:\}\$_tmp"; done; printf "\$_tmp")"
>      done
>    '';
>  
> +  preConfigure= ''
> +    configureFlagsArray+=("--exec-prefix=$dev")

This will not be used with meson, so you can just remove it. Actually, it does not seem to do anything even with autotools.
