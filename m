From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jitsi-meet: init
Date: Sat, 21 Mar 2020 22:15:11 +0000
Message-ID: <82920.rc396033856@nixpkgs.nixlore.dev>
In-Reply-To: <82920.rc396030944@nixpkgs.nixlore.dev>
References: <82920@nixpkgs.nixlore.dev> <82920.rc396030944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82920#discussion_r396033856
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/jitsi-meet.nix b/nixos/modules/services/networking/jitsi-meet.nix
> @@ -0,0 +1,354 @@
> [...]
> +        chown root:jitsi-meet /etc/jitsi/jicofo/prosody-ca.jks
> +      '';
> +    };
> +
> +    services.nginx = {
> +      enable = true;
> +      virtualHosts.${cfg.hostname} = {
> +        enableACME = true;

The nextcloud service configures the virtual host, but only the minium. Things like enabling SSL need to be done by setting `services.nginx.virtualHosts.${hostname}.enableACME` and `services.nginx.virtualHosts.${hostname}.forceSSL` explicitly in your nixos config.

So far it worked well so I think its good to take the same route here too.
