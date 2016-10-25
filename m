From: "KaiHa" <KaiHa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vnstat: add option to start vnstatd
Date: Tue, 25 Oct 2016 05:09:43 +0000
Message-ID: <19809.rc84831660@nixpkgs.nixlore.dev>
In-Reply-To: <19809.rc84774891@nixpkgs.nixlore.dev>
References: <19809@nixpkgs.nixlore.dev> <19809.rc84774891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19809#discussion_r84831660
X-GitHub-Login: KaiHa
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

That chmod is there so others have read permissions on _/var/lib/vnstat/_
As long as _vnstatd_ is the owner of _/var/lib/vnstat_ I believe that chmod will succeed. If _/var/lib/vnstat_ is owned by someone else, a chmod alone is not sufficient to fix this. Should I add also a chown into the preStart rule? For me that would feel a little weird.
