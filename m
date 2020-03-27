From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jitsi-meet: init
Date: Fri, 27 Mar 2020 12:00:24 +0000
Message-ID: <82920.rc399214910@nixpkgs.nixlore.dev>
In-Reply-To: <82920.rc396030944@nixpkgs.nixlore.dev>
References: <82920@nixpkgs.nixlore.dev> <82920.rc396030944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82920#discussion_r399214910
X-GitHub-Login: ghost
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

Acme should not be enabled, this invokes the `security.acme.acceptTerms` EULA assertion.
