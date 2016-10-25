From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vnstat: add option to start vnstatd
Date: Tue, 25 Oct 2016 10:59:33 +0000
Message-ID: <19809.rc84877441@nixpkgs.nixlore.dev>
In-Reply-To: <19809.rc84774891@nixpkgs.nixlore.dev>
References: <19809@nixpkgs.nixlore.dev> <19809.rc84774891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19809#discussion_r84877441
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

I'm thinking of the case where vnstatd no longer owns the folder, yes. I don't think it's weird to ensure consistent ownership, why do you think so?
