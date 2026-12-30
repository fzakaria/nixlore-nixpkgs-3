From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Servarr additional systemd hardening
Date: Wed, 30 Dec 2026 18:49:15 +0000
Message-ID: <594773.rc5101820677@nixpkgs.nixlore.dev>
In-Reply-To: <594773.rc5076490720@nixpkgs.nixlore.dev>
References: <594773@nixpkgs.nixlore.dev> <594773.rc5076490720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594773#discussion_r5101820677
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

My concern is mainly about future maintenance. Ideally the three modules would have the same set of hardening options applied to each of them, and future edits can be kept in sync.

Maybe this means the sonarr and radarr modules need to gain `PrivateIPC = true`, `PrivateMounts = true`, `PrivatePIDs = true` and `ProtectSystem = "full"` if like you say they cause no issues.

Though, unless I am mistaken, the `SystemCallFilter=` line in the sonarr and radarr modules is more restrictive than yours.
