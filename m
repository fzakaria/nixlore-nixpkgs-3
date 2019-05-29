From: "RaunoVV" <RaunoVV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pixiecore: initial commit
Date: Wed, 29 May 2019 08:54:04 +0000
Message-ID: <62113.rc288459932@nixpkgs.nixlore.dev>
In-Reply-To: <62113.rc287904563@nixpkgs.nixlore.dev>
References: <62113@nixpkgs.nixlore.dev> <62113.rc287904563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62113#discussion_r288459932
X-GitHub-Login: RaunoVV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pixiecore.nix b/nixos/modules/services/networking/pixiecore.nix
> @@ -0,0 +1,114 @@
> [...]
> +      wantedBy = [ "multi-user.target"];
> +      preStart = ''
> +      '';
> +      serviceConfig = {
> +        Type="simple";
> +        PIDFile="/run/pixiecore.pid";
> +        PermissionsStartOnly = true;
> +        ExecStart  = "${pkgs.pixiecore}/bin/pixiecore boot ${cfg.kernel} ${cfg.initrd} ${optionalString (cfg.cmdLine != "") "--cmdline=\\\'${cfg.cmdLine}\\\'"} ${optionalString cfg.debug "--debug"} ${optionalString cfg.logTimestamps "--log-timestamps"} ${optionalString cfg.dhcpNoBind "--dhcp-no-bind"} ${optionalString (cfg.listen != "") "--listen-addr ${cfg.listen}"} ${optionalString (cfg.port != 0) "--port ${toString cfg.port}"} ${optionalString (cfg.statusPort!= 0) "--status-port ${toString cfg.statusPort}"}";

It should log to syslog
