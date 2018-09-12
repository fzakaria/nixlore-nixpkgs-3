From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] prometheus-alertmanager module: implement meshing
Date: Wed, 12 Sep 2018 18:50:37 +0000
Message-ID: <46571.rc217148420@nixpkgs.nixlore.dev>
In-Reply-To: <46571.rc217148321@nixpkgs.nixlore.dev>
References: <46571@nixpkgs.nixlore.dev> <46571.rc217148321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46571#discussion_r217148420
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/alertmanager.nix b/nixos/modules/services/monitoring/prometheus/alertmanager.nix
> @@ -99,31 +107,66 @@ in {
> [...]
>    config = mkIf cfg.enable {
>      networking.firewall.allowedTCPPorts = optional cfg.openFirewall cfg.port;
>  
> +    users.extraUsers."${cfg.user}".group = cfg.group;
> +    users.extraGroups."${cfg.group}" = { };
> +
> +    systemd.tmpfiles.rules = [
> +      "d ${cfg.stateDir} 0770 ${cfg.user} ${cfg.group} -"

`RuntimeDirectory` provided by systemd might be better.
