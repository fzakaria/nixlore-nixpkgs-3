From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] keepalived service: init
Date: Mon, 13 Feb 2017 23:09:21 +0000
Message-ID: <22755.rc100922968@nixpkgs.nixlore.dev>
In-Reply-To: <22755@nixpkgs.nixlore.dev>
References: <22755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22755#discussion_r100922968
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/keepalived.nix b/nixos/modules/services/networking/keepalived.nix
> @@ -0,0 +1,53 @@
> [...]
> +  };
> +
> +  config = mkIf cfg.enable {
> +
> +    systemd.services.keepalived = {
> +      description = "Keepalive Daemon (LVS and VRRP)";
> +      after = [ "network.target" "syslog.target" ];
> +      wants = [ "network.target" ];

Explicit dependency on `network.target` is probably redundant, it'll be part of normal bootup anyway. Also, `network.target` is very weakly defined. All you can be sure of is that your service will be stopped *before* network on shutdown ... If you intended to require network connectivity or something, you'd depend on and order after `network-online.target`, that at least is semantically more correct.
