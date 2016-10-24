From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vnstat: add option to start vnstatd
Date: Mon, 24 Oct 2016 20:22:51 +0000
Message-ID: <19809.rc84774891@nixpkgs.nixlore.dev>
In-Reply-To: <19809.patch.0f8489e4b841@nixpkgs.nixlore.dev>
References: <19809@nixpkgs.nixlore.dev> <19809.patch.0f8489e4b841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19809#discussion_r84774891
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/vnstat.nix b/nixos/modules/services/monitoring/vnstat.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +    systemd.services.vnstat = {
> +      description = "vnStat network traffic monitor";
> +      path = [ pkgs.coreutils ];
> +      after = [ "network.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +      unitConfig.documentation = "man:vnstatd(1) man:vnstat(1) man:vnstat.conf(5)";
> +      preStart = "chmod 755 /var/lib/vnstat";

You can do `serviceConfig.PermissionsStartOnly = true` to run `preStart` as root, otherwise it might fail if ownership/permissions ever get out of whack.
