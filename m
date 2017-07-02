From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stdenv: Refactor meta checks
Date: Sun, 02 Jul 2017 13:01:43 +0000
Message-ID: <27045.rc125182864@nixpkgs.nixlore.dev>
In-Reply-To: <27045@nixpkgs.nixlore.dev>
References: <27045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27045#discussion_r125182864
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/check-meta.nix b/lib/check-meta.nix
> @@ -0,0 +1,200 @@
> [...]
> +    hasAllowedInsecure = attrs:
> +      (attrs.meta.knownVulnerabilities or []) == [] ||
> +      allowInsecurePredicate attrs ||
> +      builtins.getEnv "NIXPKGS_ALLOW_INSECURE" == "1";
> +
> +    showLicense = license: license.shortName or "unknown";
> +
> +    pos_str = meta.position or "«unknown-file»";

what is the reason to switch to use snake_case here and below?
