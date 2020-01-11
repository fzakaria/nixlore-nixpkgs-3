From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] firefoxPackages.tor-browser: 8.5.6 -> 9.0.4
Date: Sat, 11 Jan 2020 12:49:31 +0000
Message-ID: <77507.rc365519644@nixpkgs.nixlore.dev>
In-Reply-To: <77507.patch.6d2e2b4eac11@nixpkgs.nixlore.dev>
References: <77507@nixpkgs.nixlore.dev> <77507.patch.6d2e2b4eac11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77507#discussion_r365519644
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/packages.nix b/pkgs/applications/networking/browsers/firefox/packages.nix
> @@ -197,8 +197,127 @@ in {
> [...]
> +        other UNIX program and doesn't expect you to run it from a
> +        bundle.
> +
> +        It will use your default Firefox profile if you're not careful
> +        even! Be careful!
> +
> +        It will clash with firefox binary if you install both. But it
> +        should not be a problem because you should run browsers in

This sounds like very opinionated talking. It might be generally accepted that having more isolation is better but I do not think this kind of statement should be here.

If you should not run it as the same user or on a VM why aren't we providing the tooling around that? I think that would be reasonable if that level of isolation is suggested. I am running Firefox in different namespaces as well but would never expect that from others unless there would be the required tooling for users to deal with it.
