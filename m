From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jitsi-meet: init
Date: Sat, 28 Mar 2020 23:52:31 +0000
Message-ID: <82920.rc399723867@nixpkgs.nixlore.dev>
In-Reply-To: <82920.rc399703681@nixpkgs.nixlore.dev>
References: <82920@nixpkgs.nixlore.dev> <82920.rc399703681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82920#discussion_r399723867
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/jitsi-meet.nix b/nixos/modules/services/networking/jitsi-meet.nix
> @@ -0,0 +1,398 @@
> [...]
> +    videobridge = {
> +      config = mkOption {
> +        type = attrsOf str;
> +        default = {
> +          "org.jitsi.videobridge.AUTHORIZED_SOURCE_REGEXP" = "focus@auth.${cfg.hostName}/.*";
> +          "org.jitsi.videobridge.TCP_HARVESTER_PORT" = "4443";
> +          "org.jitsi.videobridge.SINGLE_PORT_HARVESTER_PORT" = "10000";
> +        };

Good point, I've changed the module so that it's not necessary to override the whole default now. Having two similar options would be confusing IMO.

Also changed the semantics of `services.jitisi-meet.config` so it's now deep-merged with defaults, before it was only possible to override top-level keys.
