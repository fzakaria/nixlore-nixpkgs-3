From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jitsi-meet: init
Date: Sat, 21 Mar 2020 21:33:34 +0000
Message-ID: <82920.rc396031122@nixpkgs.nixlore.dev>
In-Reply-To: <82920@nixpkgs.nixlore.dev>
References: <82920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82920#discussion_r396031122
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/jitsi-meet.nix b/nixos/modules/services/networking/jitsi-meet.nix
> @@ -0,0 +1,354 @@
> [...]
> +        LimitNOFILE = 65000;
> +      };
> +    };
> +
> +    environment.etc."jitsi/videobridge/sip-communicator.properties".source = jvbConfig;
> +    environment.etc."jitsi/videobridge/logging.properties".text = loggingProperties;
> +
> +    networking.firewall.allowedTCPPorts = mkIf cfg.videobridge.openFirewall [ 4443 10000 ];

As the user is able to define custom ports (line 91 & 96) shouldn't we use those here?
