From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jitsi-meet: init
Date: Fri, 27 Mar 2020 19:58:54 +0000
Message-ID: <82920.rc399508208@nixpkgs.nixlore.dev>
In-Reply-To: <82920.rc396030809@nixpkgs.nixlore.dev>
References: <82920@nixpkgs.nixlore.dev> <82920.rc396030809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82920#discussion_r399508208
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

Added the option, as well as `services.jitsi-meet.prosody.enable`.
