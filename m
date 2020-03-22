From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jitsi-meet: init
Date: Sun, 22 Mar 2020 15:32:22 +0000
Message-ID: <82920.rc396106643@nixpkgs.nixlore.dev>
In-Reply-To: <82920.rc396030809@nixpkgs.nixlore.dev>
References: <82920@nixpkgs.nixlore.dev> <82920.rc396030809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82920#discussion_r396106643
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/jitsi-meet.nix b/nixos/modules/services/networking/jitsi-meet.nix
> @@ -0,0 +1,354 @@
> [...]
> +        rm -f /etc/jitsi/jicofo/prosody-ca.jks
> +        ${pkgs.jre}/bin/keytool -importcert -file auth.${cfg.hostname}.crt -keystore /etc/jitsi/jicofo/prosody-ca.jks -storepass javapls -noprompt
> +        chown root:jitsi-meet /etc/jitsi/jicofo/prosody-ca.jks
> +      '';
> +    };
> +
> +    services.nginx = {
> +      enable = true;

My plan was to add boolean `services.jitsi-meet.nginx.enable` in later PR to be able to turn off the nginx integration to facilitate more complex setups where e.g. user configures it themselves or where the videobridge is running on another host. However `mkDefault` doesn't hurt anything for now.
