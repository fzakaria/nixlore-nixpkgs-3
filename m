From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: adjust renewal timer options
Date: Sat, 29 Feb 2020 12:57:09 +0000
Message-ID: <80856.rc386026685@nixpkgs.nixlore.dev>
In-Reply-To: <80856.patch.7b14bbd7342c@nixpkgs.nixlore.dev>
References: <80856@nixpkgs.nixlore.dev> <80856.patch.7b14bbd7342c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80856#discussion_r386026685
X-GitHub-Login: lukateras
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

If this ever evaluates to `null` (which it seemingly can't because this is inside a function that maps over `cfg.certs`), the resulting line in the unit config file is:

```
AccuracySec=
```

Which doesn't look valid for a non-list setting.
