From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wlrobs: init at tip
Date: Tue, 10 Sep 2019 00:47:20 +0000
Message-ID: <67897.rc322511591@nixpkgs.nixlore.dev>
In-Reply-To: <67897.rc320167102@nixpkgs.nixlore.dev>
References: <67897@nixpkgs.nixlore.dev> <67897.rc320167102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67897#discussion_r322511591
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/wlrobs.nix b/pkgs/applications/video/obs-studio/wlrobs.nix
> @@ -0,0 +1,40 @@
> [...]
> +  buildPhase = ''
> +    cd Release
> +    make
> +  '';
> +  installPhase = ''
> +    PLUGIN_FOLDER="$out/share/obs/obs-plugins/wlrobs/bin/64bit"
> +    mkdir -p "$PLUGIN_FOLDER"
> +    cp libwlrobs.so "$PLUGIN_FOLDER"

Admittedly, I am not sure what this does for this particular case, but fixed.
