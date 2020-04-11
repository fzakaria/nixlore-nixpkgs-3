From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jitsi-meet: init
Date: Sat, 11 Apr 2020 20:46:30 +0000
Message-ID: <82920.rc407109185@nixpkgs.nixlore.dev>
In-Reply-To: <82920.patch.8e8a3d7e12fa@nixpkgs.nixlore.dev>
References: <82920@nixpkgs.nixlore.dev> <82920.patch.8e8a3d7e12fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82920#discussion_r407109185
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/jitsi-meet.nix b/nixos/modules/services/web-apps/jitsi-meet.nix
> @@ -0,0 +1,497 @@
> [...]
> +    "-Dnet.java.sip.communicator.SC_HOME_DIR_NAME" = "jicofo";
> +    "-Djava.util.logging.config.file" = "/etc/jitsi/jicofo/logging.properties";
> +    "-Djavax.net.ssl.trustStore" = "${dataDir}/prosody-ca.jks";
> +    "-Djavax.net.ssl.trustStorePassword" = "javapls";
> +  };
> +  jicofoConfig = pkgs.writeText "sip-communicator.properties" (
> +    concatStringsSep "\n" (mapAttrsToList (k: v: "${k}=${v}") cfg.jicofo.config)
> +  );

I'd prefer if these args could all be a bit more closer to their usage - they're not used in multiple places anyways.
