From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] syncthing: Add discovery/relay servers, improve build
Date: Thu, 15 Feb 2018 07:31:03 +0000
Message-ID: <34831.rc168396066@nixpkgs.nixlore.dev>
In-Reply-To: <34831.patch.7eaf44ecd90d@nixpkgs.nixlore.dev>
References: <34831@nixpkgs.nixlore.dev> <34831.patch.7eaf44ecd90d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34831#discussion_r168396066
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/syncthing/default.nix b/pkgs/applications/networking/syncthing/default.nix
> @@ -1,57 +1,115 @@
> [...]
> -    substitute etc/linux-systemd/system/syncthing@.service \
> -               $out/lib/systemd/system/syncthing@.service \
> -               --replace /usr/bin/syncthing $out/bin/syncthing
> +    patches = [ ./add-stcli-target.patch ];
> +    target = "stcli";
> +
> +    installPhase = ''
> +      mkdir -p $out/bin

Or here
