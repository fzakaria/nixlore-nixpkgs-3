From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jitsi-meet: init
Date: Mon, 20 Apr 2020 08:56:06 +0000
Message-ID: <82920.rc411208885@nixpkgs.nixlore.dev>
In-Reply-To: <82920.patch.8e8a3d7e12fa@nixpkgs.nixlore.dev>
References: <82920@nixpkgs.nixlore.dev> <82920.patch.8e8a3d7e12fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82920#discussion_r411208885
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/jitsi-meet.nix b/nixos/modules/services/web-apps/jitsi-meet.nix
> @@ -0,0 +1,503 @@
> [...]
> +          # used for jicofo<->prosody user connection
> +          echo | ${config.services.prosody.package}/bin/prosodyctl cert generate auth.${cfg.hostName}
> +        fi
> +
> +        # don't know how to add it to the system-wide ceritificate bundle, instead convert it to java truststore and pass it to jicofo
> +        rm -f /var/lib/jitsi-meet/prosody-ca.jks
> +        ${pkgs.jre}/bin/keytool -importcert -file auth.${cfg.hostName}.crt -keystore /var/lib/jitsi-meet/prosody-ca.jks -storepass javapls -noprompt
> +        chown root:jitsi-meet /var/lib/jitsi-meet/prosody-ca.jks

If using ACME certificates, we also wouldn't need to fiddle with the Java Keystore.
