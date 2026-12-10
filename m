From: "rntpts" <rntpts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lk-jwt-service: migrate to rfc42-style options
Date: Thu, 10 Dec 2026 17:42:07 +0000
Message-ID: <597271.rc4876558398@nixpkgs.nixlore.dev>
In-Reply-To: <597271.rc4874573966@nixpkgs.nixlore.dev>
References: <597271@nixpkgs.nixlore.dev> <597271.rc4874573966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597271#discussion_r4876558398
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210174207.HhXC08KzldO1HAiq8w6_gzh-O6tUKzu-QuStHbbBovg@z>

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

The logic in the let block is only necessary because I want to support encrypted credentials via `ImportCredential=`. Without that, these just map directly to `LoadCredential=${name}:${value}` and `Environment=${name}=%d/${name}`.

The `ImportCredential=` is something I don't want to remove. It's annoying enough that most modules hard code `LoadCredential=` with `path` options (if using credentials at all, like this module did), as `LoadCredential=` supports more than paths and doesn't support encrypted credentials.

Also, explicit options with specific credential names would not really get us anything. Options and credential names would just be named by their environment variable anyway, same as now, and users would use them the same way.

Then there's the whole not hardcoding options part, see the other comment.
