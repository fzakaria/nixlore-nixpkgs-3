From: "rntpts" <rntpts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lk-jwt-service: migrate to rfc42-style options
Date: Fri, 04 Dec 2026 10:54:19 +0000
Message-ID: <597271.rc4798837296@nixpkgs.nixlore.dev>
In-Reply-To: <597271.patch.81d706a7b253@nixpkgs.nixlore.dev>
References: <597271@nixpkgs.nixlore.dev> <597271.patch.81d706a7b253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597271#discussion_r4798837296
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261204105419.l9zSQfP4KNaSbS3fqZBArcP5uAPq_gcEAw-Nb-mXbSM@z>

> diff --git a/nixos/modules/services/matrix/lk-jwt-service.nix b/nixos/modules/services/matrix/lk-jwt-service.nix
> @@ -6,38 +6,103 @@
> [...]
> +    quadradical
> +    rntpts
> +  ];
> +
> +  imports = [
> +    (mkRenamedOptionModule
> +      [ "services" "lk-jwt-service" "port" ]
> +      [ "services" "lk-jwt-service" "environment" "LIVEKIT_JWT_PORT" ]

Not sure what to do about this. This fails evaluation for the common case because the systemd environment option doesn't accept numbers. The variable is also deprecated upstream in favor of `LIVEKIT_JWT_BIND` which accepts a different format.

Options:
1. manually add option and warning, map to `LIVEKIT_JWT_BIND`
2. do a breaking change and just drop the renaming
3. leave it like this, still a breaking change
 
I want to avoid having to keep the manual legacy cruft around and option 1 requires that. 2 on the other hand is a breaking change, which this PR wouldn't be otherwise.
3 is basically useless, might as well do a proper breaking change then.
