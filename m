From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jitsi-meet: init
Date: Thu, 30 Apr 2020 12:21:46 +0000
Message-ID: <82920.rc417968604@nixpkgs.nixlore.dev>
In-Reply-To: <82920.rc417930574@nixpkgs.nixlore.dev>
References: <82920@nixpkgs.nixlore.dev> <82920.rc417930574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82920#discussion_r417968604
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

Unfortunately the documentation is a bit lacking and needs to be combined with reverse engineering the Debian packages and digging through [Jitsi Discourse](https://community.jitsi.org/):(

For example according to https://github.com/jitsi/jitsi-meet/blob/master/doc/scalable-installation.md#jitsi-videobridge2 manual configuration of NAT addresses is no longer needed which I had no idea about.
