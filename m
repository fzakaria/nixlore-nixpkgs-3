From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audiobookshelf: 2.39.0 -> 3.0.0
Date: Sun, 20 Dec 2026 23:04:53 +0000
Message-ID: <605242.rc4995484755@nixpkgs.nixlore.dev>
In-Reply-To: <605242.patch.70346ed513ac@nixpkgs.nixlore.dev>
References: <605242@nixpkgs.nixlore.dev> <605242.patch.70346ed513ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605242#discussion_r4995484755
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/audiobookshelf/client.nix b/pkgs/by-name/au/audiobookshelf/client.nix
> @@ -1,28 +1,52 @@
> [...]
> +    inherit pnpm;
> +    fetcherVersion = 5;
> +    hash = "sha256-Wj4ExP3aisdaZo0JKeLhGFa4HknfFAxRaQsneTJjp3o=";
> +  };
>  
> -  npmBuildScript = "generate";
> +  env = {
> +    NEXT_TELEMETRY_DISABLED = "1";

figure we want to opt-out of next.js telemetry
