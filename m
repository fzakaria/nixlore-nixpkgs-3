From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jitsi-meet: init
Date: Thu, 30 Apr 2020 11:20:05 +0000
Message-ID: <82920.rc417937477@nixpkgs.nixlore.dev>
In-Reply-To: <82920.rc417930574@nixpkgs.nixlore.dev>
References: <82920@nixpkgs.nixlore.dev> <82920.rc417930574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82920#discussion_r417937477
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/jitsi-meet.nix b/nixos/modules/services/web-apps/jitsi-meet.nix
> @@ -0,0 +1,362 @@
> [...]
> +        saslauth = mkDefault true;
> +        tls = mkDefault true;
> +      };
> +      extraModules = [ "pubsub" ];
> +      extraConfig = ''
> +        certificates = "${config.services.prosody.dataDir}"
> +
> +        Component "conference.${cfg.hostName}" "muc"

Also regarding deprecation: https://github.com/jitsi/jitsi-videobridge/blob/master/doc/muc.md
