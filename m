From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wlrobs: init at tip
Date: Tue, 10 Sep 2019 00:45:02 +0000
Message-ID: <67897.rc322511152@nixpkgs.nixlore.dev>
In-Reply-To: <67897.rc320165935@nixpkgs.nixlore.dev>
References: <67897@nixpkgs.nixlore.dev> <67897.rc320165935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67897#discussion_r322511152
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/wlrobs.nix b/pkgs/applications/video/obs-studio/wlrobs.nix
> @@ -0,0 +1,40 @@
> [...]
> +  installPhase = ''
> +    PLUGIN_FOLDER="$out/share/obs/obs-plugins/wlrobs/bin/64bit"
> +    mkdir -p "$PLUGIN_FOLDER"
> +    cp libwlrobs.so "$PLUGIN_FOLDER"
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "OBS capture plugin for wlroots-based compositors like Sway.";

Oops, fixed, thanks.
