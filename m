From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: adjust renewal timer options
Date: Mon, 24 Feb 2020 17:43:13 +0000
Message-ID: <80856.c590459539@nixpkgs.nixlore.dev>
In-Reply-To: <80856@nixpkgs.nixlore.dev>
References: <80856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80856#issuecomment-590459539
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Leave it. I'm also not convinced that assert will live forever

On Mon, Feb 24, 2020, 16:40 Emily <notifications@github.com> wrote:

> *@emilazy* commented on this pull request.
> ------------------------------
>
> In nixos/modules/security/acme.nix
> <https://github.com/NixOS/nixpkgs/pull/80856#discussion_r383340084>:
>
> > @@ -399,7 +399,17 @@ in
>        systemd.tmpfiles.rules =
>          map (data: "d ${data.webroot}/.well-known/acme-challenge - ${data.user} ${data.group}") (filter (data: data.webroot != null) (attrValues cfg.certs));
>
> -      systemd.timers = flip mapAttrs' cfg.certs (cert: data: nameValuePair
> +      systemd.timers = let
> +        # Allow systemd to pick a convenient time within the day
> +        # to run the check.
> +        # This allows the coalescing of multiple timer jobs.
> +        # We divide by the number of certificates so that if you
> +        # have many certificates, the renewals are distributed over
> +        # the course of the day to avoid rate limits.
> +        numCerts = length (attrNames cfg.certs);
> +        _24hSecs = 60 * 60 * 24;
> +        AccuracySec = if numCerts == 0 then null else "${toString (builtins.div _24hSecs numCerts)}s";
>
> Makes sense; I was just defensively avoiding the division by zero, though
> I suppose with lazy evaluation there's not really much point. I can adjust
> this if you'd prefer, though I'm not entirely convinced that that assert
> will last forever :)
>
> —
> You are receiving this because your review was requested.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/80856?email_source=notifications&email_token=AAEZNI44A5REZ6XKUGTWPKDREPS5FA5CNFSM4KZWVUP2YY3PNVWWK3TUL52HS4DFWFIHK3DMKJSXC5LFON2FEZLWNFSXPKTDN5WW2ZLOORPWSZGOCWVFI6I#discussion_r383340084>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAEZNIYGBM7IL3SCTP6SR3LREPS5FANCNFSM4KZWVUPQ>
> .
>
