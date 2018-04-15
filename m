From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mediathekview: 9 -> 13.2.1
Date: Sun, 15 Apr 2018 13:53:31 +0000
Message-ID: <38964.rc181583786@nixpkgs.nixlore.dev>
In-Reply-To: <38964.patch.88098b14d4d5@nixpkgs.nixlore.dev>
References: <38964@nixpkgs.nixlore.dev> <38964.patch.88098b14d4d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38964#discussion_r181583786
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mediathekview/default.nix b/pkgs/applications/video/mediathekview/default.nix
> @@ -1,31 +1,39 @@
> [...]
> +    install -m644 -t $out/share/doc Anleitung/*.pdf
> +    cd Copyright
> +    find -type f -exec install -Dm 755 "{}" "$out/share/licenses/{}" \;
> +    cd ..
> +    bin="$out/bin/mediathek"
> +    cat >> "$bin" << EOF
> +    #!${bash}/bin/sh
> +    exec ${jre}/bin/java -cp "$out/lib/*" -Xms128M -Xmx1G -jar "$out/MediathekView.jar" "\$@"

use makeWrapper here.
