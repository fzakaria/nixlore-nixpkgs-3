From: "tadeokondrak" <tadeokondrak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wlrobs: init at tip
Date: Tue, 10 Sep 2019 00:56:27 +0000
Message-ID: <67897.rc322513203@nixpkgs.nixlore.dev>
In-Reply-To: <67897.rc320167102@nixpkgs.nixlore.dev>
References: <67897@nixpkgs.nixlore.dev> <67897.rc320167102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67897#discussion_r322513203
X-GitHub-Login: tadeokondrak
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

The replacement for the three lines would be `install -D libwlrobs.so $out/share/obs/obs-plugins/wlrobs/bin/64bit/libwlrobs.so`
