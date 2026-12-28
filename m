From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Servarr additional systemd hardening
Date: Mon, 28 Dec 2026 16:57:52 +0000
Message-ID: <594773.rc5076490720@nixpkgs.nixlore.dev>
In-Reply-To: <594773.patch.ff7eb19ab73e@nixpkgs.nixlore.dev>
References: <594773@nixpkgs.nixlore.dev> <594773.patch.ff7eb19ab73e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594773#discussion_r5076490720
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/servarr/lidarr.nix b/nixos/modules/services/misc/servarr/lidarr.nix
> @@ -70,6 +70,37 @@ in
> [...]
> +        RestrictAddressFamilies = [
> +          "AF_INET" # ipv4
> +          "AF_INET6" # ipv6
> +        ];
> +        SystemCallFilter = [
> +          "@system-service"
> +        ];
> +

For easier maintenance, I think it'd be better to copy the hardening options used by sonarr/radarr verbatim, e.g. here's sonarr: https://github.com/NixOS/nixpkgs/blob/115ef020f42ed6b8b55ee317ee6f5144700d5aeb/nixos/modules/services/misc/servarr/sonarr.nix#L90-L122
