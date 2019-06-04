From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] thanos: init at 0.6.0 & NixOS module
Date: Tue, 04 Jun 2019 14:39:03 +0000
Message-ID: <60500.rc290331863@nixpkgs.nixlore.dev>
In-Reply-To: <60500.patch.0a59be7136db@nixpkgs.nixlore.dev>
References: <60500@nixpkgs.nixlore.dev> <60500.patch.0a59be7136db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60500#discussion_r290331863
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/thanos.nix b/nixos/modules/services/monitoring/thanos.nix
> @@ -0,0 +1,770 @@
> [...]
> +  };
> +
> +  config = mkMerge [
> +
> +    (mkIf cfg.sidecar.enable {
> +      systemd.services.thanos-sidecar = {
> +        wantedBy = [ "multi-user.target" ];
> +        after    = [ "network.target" "prometheus2.service" ];

should we enable prometheus (`services.prometheus.enable`) or write an assertion for it?
