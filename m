From: "rntpts" <rntpts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lk-jwt-service: migrate to rfc42-style options
Date: Sun, 06 Dec 2026 18:17:44 +0000
Message-ID: <597271.rc4818109634@nixpkgs.nixlore.dev>
In-Reply-To: <597271.patch.81d706a7b253@nixpkgs.nixlore.dev>
References: <597271@nixpkgs.nixlore.dev> <597271.patch.81d706a7b253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597271#discussion_r4818109634
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261206181744.0BAohPGUtu77SeTPA7XthDW0fU-BynrmO0vH-5Q3dns@z>

> diff --git a/nixos/modules/services/matrix/lk-jwt-service.nix b/nixos/modules/services/matrix/lk-jwt-service.nix
> @@ -46,16 +98,13 @@ in
> [...]
> -      after = [ "network-online.target" ];
> -      environment = {
> -        LIVEKIT_URL = cfg.livekitUrl;
> -        LIVEKIT_JWT_BIND = ":${toString cfg.port}";
> -        LIVEKIT_KEY_FILE = "/run/credentials/lk-jwt-service.service/livekit-secrets";
> -      };
> +
> +      environment = cfg.environment // credentialsEnvLoad // credentialsEnvImport;

I wonder if we should disallow variables specified both in `environment` and `credentials` instead of overriding. Might catch someone accidentally having both.
Probably for a future PR though.
