From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: adjust renewal timer options
Date: Mon, 24 Feb 2020 14:19:21 +0000
Message-ID: <80856.rc383290100@nixpkgs.nixlore.dev>
In-Reply-To: <80856.rc383217220@nixpkgs.nixlore.dev>
References: <80856@nixpkgs.nixlore.dev> <80856.rc383217220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80856#discussion_r383290100
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme.nix b/nixos/modules/security/acme.nix
> @@ -399,7 +399,17 @@ in
> [...]
> +        # to run the check.
> +        # This allows the coalescing of multiple timer jobs.
> +        # We divide by the number of certificates so that if you
> +        # have many certificates, the renewals are distributed over
> +        # the course of the day to avoid rate limits.
> +        numCerts = length (attrNames cfg.certs);
> +        _24hSecs = 60 * 60 * 24;
> +        AccuracySec = if numCerts == 0 then null else "${toString (builtins.div _24hSecs numCerts)}s";

Correct, as we asser that `cfg.certs != {}` at the top. though that's a bit of a weird check in my opinion
