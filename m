From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jitsi-meet: init
Date: Thu, 30 Apr 2020 11:18:50 +0000
Message-ID: <82920.rc417936866@nixpkgs.nixlore.dev>
In-Reply-To: <82920.rc417930574@nixpkgs.nixlore.dev>
References: <82920@nixpkgs.nixlore.dev> <82920.rc417930574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82920#discussion_r417936866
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

They are - `conference.${cfg.hostName}` and `focus.${cfg.hostName}` are the same.

The linked document describes connecting videobridge as a XMPP *component* named `jitsi-videobridge.${cfg.hostName}`, which is deprecated. It is now recommended to connect the videobridge as a XMPP *client* that joins the `internal.${cfg.hostName}` MUC component.

See this part of the official [DEB package](https://github.com/jitsi/jitsi-meet/blob/master/debian/jitsi-meet-prosody.postinst#L136) or their [docker](https://github.com/jitsi/docker-jitsi-meet/blob/master/prosody/rootfs/defaults/conf.d/jitsi-meet.cfg.lua#L85), [repo](https://github.com/jitsi/docker-jitsi-meet/blob/master/env.example#L189).
