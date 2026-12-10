From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lk-jwt-service: migrate to rfc42-style options
Date: Thu, 10 Dec 2026 15:14:54 +0000
Message-ID: <597271.rc4874573966@nixpkgs.nixlore.dev>
In-Reply-To: <597271.patch.81d706a7b253@nixpkgs.nixlore.dev>
References: <597271@nixpkgs.nixlore.dev> <597271.patch.81d706a7b253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597271#discussion_r4874573966
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210151454.I-s7UbJzzH4e7NmLeF6Ag9vt_8yVtsz1WAFY8jB8E6M@z>

> diff --git a/nixos/modules/services/matrix/lk-jwt-service.nix b/nixos/modules/services/matrix/lk-jwt-service.nix
> @@ -6,38 +6,79 @@
> [...]
> -      type = lib.types.path;
> +    credentials = lib.mkOption {
> +      type = lib.types.submodule { freeformType = lib.types.attrsOf lib.types.str; };
> +      default = { };
> +      example = {
> +        LIVEKIT_KEY_FILE = "lk-jwt-service.livekit-key";
> +        LIVEKIT_AS_REGISTRATION_FILE = "/run/secrets/lk-jwt-service_as_registration";
> +      };

Can we have explicit path options that map to specific `LoadCredential` names and not all this custom logic up in the let block?
