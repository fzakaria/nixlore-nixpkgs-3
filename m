From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jitsi-meet: init
Date: Sat, 11 Apr 2020 20:39:40 +0000
Message-ID: <82920.rc407108562@nixpkgs.nixlore.dev>
In-Reply-To: <82920.patch.9ad5197657cf@nixpkgs.nixlore.dev>
References: <82920@nixpkgs.nixlore.dev> <82920.patch.9ad5197657cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82920#discussion_r407108562
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/jicofo/default.nix b/pkgs/servers/jicofo/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  installPhase = ''
> +    substituteInPlace usr/share/jicofo/jicofo.sh \
> +      --replace "exec java" "exec ${jre_headless}/bin/java"
> +
> +    mkdir -p $out/{share,bin}
> +    mv usr/share/jicofo $out/share/
> +    mv etc $out/
> +    cp ${./logging.properties-journal} $out/etc/jitsi/jicofo/logging.properties-journal

This is nowhere shipped in the source code?
