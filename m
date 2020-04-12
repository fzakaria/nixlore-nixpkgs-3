From: "ArdaXi" <ArdaXi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jitsi-meet: init
Date: Sun, 12 Apr 2020 22:36:11 +0000
Message-ID: <82920.rc407260934@nixpkgs.nixlore.dev>
In-Reply-To: <82920.rc407110048@nixpkgs.nixlore.dev>
References: <82920@nixpkgs.nixlore.dev> <82920.rc407110048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82920#discussion_r407260934
X-GitHub-Login: ArdaXi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/jitsi-meet.nix b/nixos/modules/services/web-apps/jitsi-meet.nix
> @@ -0,0 +1,497 @@
> [...]
> +          # used for jicofo<->prosody user connection
> +          echo | ${config.services.prosody.package}/bin/prosodyctl cert generate auth.${cfg.hostName}
> +        fi
> +
> +        # don't know how to add it to the system-wide ceritificate bundle, instead convert it to java truststore and pass it to jicofo
> +        rm -f ${dataDir}/prosody-ca.jks
> +        ${pkgs.jre}/bin/keytool -importcert -file auth.${cfg.hostName}.crt -keystore ${dataDir}/prosody-ca.jks -storepass javapls -noprompt
> +        chown root:jitsi-meet ${dataDir}/prosody-ca.jks

For what it's worth, the current setup mimics exactly what both the official upstream package and the manual instructions do. I would certainly not use ACME as a default. There could be some value to being able to provide custom certificates for (for example) a system with _just_ a videobridge.

That would also require the ability to run the components separately, which should probably be in a separate PR. Without that separation, it doesn't make a lot of sense to move away from contained self-signed certs.
