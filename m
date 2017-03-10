From: "MostAwesomeDude" <MostAwesomeDude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-unifi-exporter: init at 0.4.0
Date: Fri, 10 Mar 2017 16:31:03 +0000
Message-ID: <23718.rc105433770@nixpkgs.nixlore.dev>
In-Reply-To: <23718.patch.329b1297d2a6@nixpkgs.nixlore.dev>
References: <23718@nixpkgs.nixlore.dev> <23718.patch.329b1297d2a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23718#discussion_r105433770
X-GitHub-Login: MostAwesomeDude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/unifi-exporter.nix b/nixos/modules/services/monitoring/prometheus/unifi-exporter.nix
> @@ -0,0 +1,103 @@
> [...]
> +        '';
> +      };
> +
> +      unifiInsecure = mkOption {
> +        type = types.bool;
> +        default = false;
> +        description = ''
> +          Do not verify TLS certificate for UniFi Controller API.

If I enable this, does it cause verification to happen or not? The description could be more clear on this point.
