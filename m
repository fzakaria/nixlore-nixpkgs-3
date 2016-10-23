From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vnstat: add option to start vnstatd
Date: Sun, 23 Oct 2016 17:58:52 +0000
Message-ID: <19809.rc84600632@nixpkgs.nixlore.dev>
In-Reply-To: <19809.patch.0f8489e4b841@nixpkgs.nixlore.dev>
References: <19809@nixpkgs.nixlore.dev> <19809.patch.0f8489e4b841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19809#discussion_r84600632
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/vnstat.nix b/nixos/modules/services/monitoring/vnstat.nix
> @@ -0,0 +1,21 @@
> [...]
> +
> +  config = mkIf cfg.enable {
> +    systemd.services.vnstat = {
> +      description = "vnStat network traffic monitor";
> +      path = [ pkgs.coreutils ];
> +      wantedBy = [ "multi-user.target" ];
> +      serviceConfig.ExecStart = "${pkgs.vnstat}/bin/vnstatd -n";
> +      serviceConfig.ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";

Given that this runs as root, would you consider constraining the capabilities available to the main process and restrain access to the filesystem (e.g., protect home at least).
