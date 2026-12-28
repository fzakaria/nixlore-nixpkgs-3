From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] immich-public-proxy: 3.4.0 -> 4.1.2
Date: Mon, 28 Dec 2026 23:40:24 +0000
Message-ID: <579003.rc5080074894@nixpkgs.nixlore.dev>
In-Reply-To: <579003.patch.43cec18649a3@nixpkgs.nixlore.dev>
References: <579003@nixpkgs.nixlore.dev> <579003.patch.43cec18649a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579003#discussion_r5080074894
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/immich-public-proxy.nix b/nixos/modules/services/web-apps/immich-public-proxy.nix
> @@ -91,7 +114,24 @@ in
> [...]
> +    systemd.services.immich-public-proxy-upload = mkIf cfg.upload.enable {
> +      description = "Immich public proxy upload service for letting visitors add photos to shared links";
> +      after = [ "network.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +      environment = config.systemd.services.immich-public-proxy.environment // {
> +        IPP_PORT = toString cfg.upload.port;
> +      };
> +      # Same hardening as the proxy itself

Why was this not done? What's the point of putting a proxy in front of something if that proxy is less hardened than the actual thing?
