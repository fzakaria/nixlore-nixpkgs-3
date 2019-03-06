From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/knot: init
Date: Wed, 06 Mar 2019 20:17:45 +0000
Message-ID: <56922.rc263117168@nixpkgs.nixlore.dev>
In-Reply-To: <56922.rc262951081@nixpkgs.nixlore.dev>
References: <56922@nixpkgs.nixlore.dev> <56922.rc262951081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56922#discussion_r263117168
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/knot.nix b/nixos/modules/services/networking/knot.nix
> @@ -0,0 +1,94 @@
> [...]
> +      wants = [ "network.target" ];
> +      after = ["network.target" ];
> +
> +      serviceConfig = {
> +        Type = "notify";
> +        ExecStart = "${cfg.package}/bin/knotd --config=${knotConfCheck configFile} --socket=${socketFile} ${concatStringsSep " " cfg.extraArgs}";
> +        ExecReload = "${cfg.package}/bin/knotc --config=${knotConfCheck configFile} --socket=${socketFile} reload";
> +        CapabilityBoundingSet="CAP_NET_BIND_SERVICE CAP_SETPCAP";

Indeed, thanks for noticing. Cleaned up.
