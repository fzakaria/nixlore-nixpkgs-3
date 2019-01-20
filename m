From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gstreamer: fix plugin detection
Date: Sun, 20 Jan 2019 06:38:25 +0000
Message-ID: <54340.rc249266665@nixpkgs.nixlore.dev>
In-Reply-To: <54340.patch.9b7742eefc70@nixpkgs.nixlore.dev>
References: <54340@nixpkgs.nixlore.dev> <54340.patch.9b7742eefc70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54340#discussion_r249266665
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/core/default.nix b/pkgs/development/libraries/gstreamer/core/default.nix
> @@ -44,7 +44,8 @@ stdenv.mkDerivation rec {
>  
>    postInstall = ''
>      for prog in "$dev/bin/"*; do
> -        wrapProgram "$prog" --suffix GST_PLUGIN_SYSTEM_PATH : "\$(unset _tmp; for profile in \$NIX_PROFILES; do _tmp="\$profile/lib/gstreamer-1.0''$\{_tmp:+:\}\$_tmp"; done; printf "\$_tmp")"
> +        # We can't use --suffix here due to quoting so we craft the export command by hand
> +        wrapProgram "$prog" --run "export GST_PLUGIN_SYSTEM_PATH=\$GST_PLUGIN_SYSTEM_PATH"$\{GST_PLUGIN_SYSTEM_PATH:+:\}"\$(unset _tmp; for profile in \$NIX_PROFILES; do _tmp="\$profile/lib/gstreamer-1.0''$\{_tmp:+:\}\$_tmp"; done; printf "\$_tmp")"

Is there any way you could give this some breaks?
This is a very long line :smile:
