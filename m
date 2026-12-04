From: "rntpts" <rntpts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lk-jwt-service: migrate to rfc42-style options
Date: Fri, 04 Dec 2026 11:12:43 +0000
Message-ID: <597271.rc4799028687@nixpkgs.nixlore.dev>
In-Reply-To: <597271.patch.81d706a7b253@nixpkgs.nixlore.dev>
References: <597271@nixpkgs.nixlore.dev> <597271.patch.81d706a7b253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597271#discussion_r4799028687
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261204111243.6DENz4ezzA2bHVdvMHS-n3w8LLAeQZIQX44CYnumm18@z>

> diff --git a/nixos/tests/matrix/lk-jwt-service.nix b/nixos/tests/matrix/lk-jwt-service.nix
> @@ -7,19 +7,39 @@
> [...]
> +        environment = {
> +          LIVEKIT_JWT_BIND = ":8000";
> +          LIVEKIT_URL = "wss://127.0.0.1:8100";
> +          LIVEKIT_FULL_ACCESS_HOMESERVERS = "*";
> +        };
> +        credentials = {
> +          LIVEKIT_KEY_FILE = "lk-jwt-service.key";
> +        };

Somehow test both credential variants
