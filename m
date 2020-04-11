From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jitsi-meet: init
Date: Sat, 11 Apr 2020 23:41:27 +0000
Message-ID: <82920.rc407123514@nixpkgs.nixlore.dev>
In-Reply-To: <82920.rc407110048@nixpkgs.nixlore.dev>
References: <82920@nixpkgs.nixlore.dev> <82920.rc407110048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82920#discussion_r407123514
X-GitHub-Login: mmilata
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

This is the difficult part IMHO.

In theory we can, though it requires the user to create DNS records which is currently not needed. For multi-host setup we'll probably end up with offering the choice of using acme or supplying custom certificates. Both require some manual work prior to deploying the module though.

Perhaps there could be third option to disable certificate verification, which should be fine for single-host setup. I didn't know how to do that when I wrote this truststore fiddling but now I do.
