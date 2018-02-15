From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] syncthing: Add discovery/relay servers, improve build
Date: Thu, 15 Feb 2018 06:22:08 +0000
Message-ID: <34831.rc168388155@nixpkgs.nixlore.dev>
In-Reply-To: <34831.patch.7eaf44ecd90d@nixpkgs.nixlore.dev>
References: <34831@nixpkgs.nixlore.dev> <34831.patch.7eaf44ecd90d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34831#discussion_r168388155
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/syncthing/default.nix b/pkgs/applications/networking/syncthing/default.nix
> @@ -1,57 +1,99 @@
> [...]
> +      buildPhase = ''
> +        # Syncthing expects that it is checked out in $GOPATH, if that variable is
> +        # set.  Since this isn't true when we're fetching source, we can explicitly
> +        # unset it and force Syncthing to set up a temporary one for us.
> +        env GOPATH= go run build.go -no-upgrade -version v${version} build ${target}
> +      '';
> +
> +      inherit (args) installPhase;

You're passing in ```installPhase``` so you can do ```inherit installPhase```.
