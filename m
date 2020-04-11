From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jitsi-meet: init
Date: Sat, 11 Apr 2020 20:42:01 +0000
Message-ID: <82920.rc407108752@nixpkgs.nixlore.dev>
In-Reply-To: <82920.patch.be50d18b8234@nixpkgs.nixlore.dev>
References: <82920@nixpkgs.nixlore.dev> <82920.patch.be50d18b8234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82920#discussion_r407108752
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/jitsi-videobridge/default.nix b/pkgs/servers/jitsi-videobridge/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  installPhase = ''
> +    substituteInPlace usr/share/jitsi-videobridge/jvb.sh \
> +      --replace "exec java" "exec ${jre_headless}/bin/java"
> +
> +    mkdir -p $out/{bin,share/jitsi-videobridge,etc/jitsi/videobridge}
> +    mv etc/jitsi/videobridge/logging.properties $out/etc/jitsi/videobridge/
> +    cp ${./logging.properties-journal} $out/etc/jitsi/videobridge/logging.properties-journal

is this any different from the one above?
