From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] chronograf: init at 1.7.11
Date: Sat, 04 Jan 2020 01:46:29 +0000
Message-ID: <64703.rc363008594@nixpkgs.nixlore.dev>
In-Reply-To: <64703.patch.2500a2b1f42e@nixpkgs.nixlore.dev>
References: <64703@nixpkgs.nixlore.dev> <64703.patch.2500a2b1f42e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64703#discussion_r363008594
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/chronograf.nix b/nixos/modules/services/monitoring/chronograf.nix
> @@ -0,0 +1,97 @@
> [...]
> +  };
> +
> +  config = mkIf cfg.enable {
> +    systemd.tmpfiles.rules = [
> +      "d '${cfg.dataDir}' 0770 chronograf chronograf - -"
> +    ];
> +
> +    systemd.services.chronograf = {

Is it possible to reuse the [upstream service file](https://github.com/influxdata/chronograf/blob/0568cac0406fe8c15320f9864e2102635aff2cf0/etc/scripts/chronograf.service) after patching it?
