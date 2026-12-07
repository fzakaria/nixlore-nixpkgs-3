From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] modular-services: add user creation/spec support
Date: Mon, 07 Dec 2026 12:14:03 +0000
Message-ID: <579760.rc4825131941@nixpkgs.nixlore.dev>
In-Reply-To: <579760.patch.b893283acb0e@nixpkgs.nixlore.dev>
References: <579760@nixpkgs.nixlore.dev> <579760.patch.b893283acb0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579760#discussion_r4825131941
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207121403.Im_ZDGqfFHRFNAxUz1S4jkyDw_L5Nr8-zH1uX5ryY2s@z>

> diff --git a/pkgs/build-support/testers/modular-service-compliance.nix b/pkgs/build-support/testers/modular-service-compliance.nix
> @@ -52,9 +94,153 @@ let
> [...]
> +    Whether the integration supports user accounts, probed by reading the
> +    resolved identity of a service that makes no requests: the portable
> +    contract gives a user name derived from the attribute path on
> +    user-supporting platforms, and `null` on platforms without user support.
> +    An integration that does not resolve identities at all also probes as
> +    unsupported here, and is caught by testIdentityUnsupportedNull.
> +  */
> +  userSupport =

Cool that we can infer this, but I'd prefer a new parameter on the compliance suite `testers` function to make the intent explicit.
That way we can't have a situation where for whatever reason `system.services` stops supporting identity in a way that isn't caught. Unlikely, and probably caught elsewhere, but I think it's the right pattern in general.
