From: "frske" <frske@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Servarr additional systemd hardening
Date: Wed, 30 Dec 2026 17:53:22 +0000
Message-ID: <594773.rc5101247607@nixpkgs.nixlore.dev>
In-Reply-To: <594773.rc5076490720@nixpkgs.nixlore.dev>
References: <594773@nixpkgs.nixlore.dev> <594773.rc5076490720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594773#discussion_r5101247607
X-GitHub-Login: frske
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

thanks for the suggestion, I do not see exactly why we should copy the configuration verbatim, as this configuration is functional and more restrictive. The PR renaming is a welcome improvement and will proceed to.
