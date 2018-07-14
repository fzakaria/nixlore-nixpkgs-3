From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] charles: init at 4.2.6
Date: Sat, 14 Jul 2018 04:27:08 +0000
Message-ID: <43502.rc202505499@nixpkgs.nixlore.dev>
In-Reply-To: <43502.patch.d21216076254@nixpkgs.nixlore.dev>
References: <43502@nixpkgs.nixlore.dev> <43502.patch.d21216076254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43502#discussion_r202505499
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/charles/default.nix b/pkgs/applications/networking/charles/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +
> +    mkdir -p $out/share/applications
> +    ln -s ${desktopItem}/share/applications/* $out/share/applications/
> +
> +    for dim in 16x16 32x32 64x64 128x128 256x256 512x512; do
> +      install -D -m644 icon/$dim/apps/charles-proxy.png \
> +        $out/share/icons/hicolor/$dim/apps/charles.png
> +      for mimetype in application-har+json.png application-vnd.tcpdump.pcap.png application-x-charles-savedsession.png application-x-charles-trace.png; do

Can we do something similar here? It seems brittle to manually track these files.
