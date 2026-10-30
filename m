From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] modular-services: add user creation/spec support
Date: Fri, 30 Oct 2026 15:04:15 +0000
Message-ID: <579760.rc4425077443@nixpkgs.nixlore.dev>
In-Reply-To: <579760.patch.4c8b422e00dd@nixpkgs.nixlore.dev>
References: <579760@nixpkgs.nixlore.dev> <579760.patch.4c8b422e00dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579760#discussion_r4425077443
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261030150415.W21AV6J72sEPvPXIomDucocoBLOtklglh5F1avKZSfY@z>

> diff --git a/pkgs/build-support/testers/modular-service-compliance.nix b/pkgs/build-support/testers/modular-service-compliance.nix
> @@ -52,9 +94,173 @@ let
> [...]
> +    user-supporting platforms, and `null` on platforms without user support.
> +    An integration that does not resolve identities at all also probes as
> +    unsupported here, and is caught by testIdentityUnsupportedNull.
> +  */
> +  userSupport =
> +    let
> +      svc = evalResult.config.identity-plain or { };
> +      v = if svc ? identity then svc.identity.user else null;

this could get a more descriptive name
