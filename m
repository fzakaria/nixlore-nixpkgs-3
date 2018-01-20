From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/stunnel: add module
Date: Sat, 20 Jan 2018 10:21:11 +0000
Message-ID: <33151.rc162779367@nixpkgs.nixlore.dev>
In-Reply-To: <33151.patch.0497d296cf5e@nixpkgs.nixlore.dev>
References: <33151@nixpkgs.nixlore.dev> <33151.patch.0497d296cf5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33151#discussion_r162779367
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/stunnel.nix b/nixos/modules/services/networking/stunnel.nix
> @@ -0,0 +1,221 @@
> [...]
> +           cfg.clients)
> +      }
> +    '';
> +
> +    systemd.services.stunnel = {
> +      description = "stunnel TLS tunneling service";
> +      after = [ "network-online.target" ];
> +      wants = [ "network-online.target" ];

`network.target` should be enough. Then stunnel will be stopped before the network is on shutdown.
