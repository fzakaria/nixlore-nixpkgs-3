From: "fadenb" <fadenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heartbeat service: init
Date: Sat, 01 Jul 2017 19:31:10 +0000
Message-ID: <27019.rc125167653@nixpkgs.nixlore.dev>
In-Reply-To: <27019.rc125166362@nixpkgs.nixlore.dev>
References: <27019@nixpkgs.nixlore.dev> <27019.rc125166362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27019#discussion_r125167653
X-GitHub-Login: fadenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/heartbeat.nix b/nixos/modules/services/logging/heartbeat.nix
> @@ -0,0 +1,69 @@
> [...]
> +    systemd.services.heartbeat = with pkgs; {
> +      description = "heartbeat log shipper";
> +      wantedBy = [ "multi-user.target" ];
> +      preStart = ''
> +        mkdir -p ${cfg.stateDir}/data
> +        mkdir -p ${cfg.stateDir}/logs
> +      '';
> +      serviceConfig = {

@joachifm heartbeat documentation ( https://www.elastic.co/guide/en/beats/heartbeat/current/configuration-heartbeat-options.html#monitor-type ) states that root is required for icmp type monitors but it seems to be working fine with a "cap_net_raw+p" wrapper. I will change the PR accordingly
