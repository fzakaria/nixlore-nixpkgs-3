From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] firefoxPackages.tor-browser: 8.5.6 -> 9.0.4
Date: Sat, 11 Jan 2020 12:46:39 +0000
Message-ID: <77507.rc365519524@nixpkgs.nixlore.dev>
In-Reply-To: <77507.patch.6d2e2b4eac11@nixpkgs.nixlore.dev>
References: <77507@nixpkgs.nixlore.dev> <77507.patch.6d2e2b4eac11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77507#discussion_r365519524
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/packages.nix b/pkgs/applications/networking/browsers/firefox/packages.nix
> @@ -197,8 +197,127 @@ in {
> [...]
> +        I.e. it's a variant of Firefox with less fingerprinting and
> +        some isolation features you can't get with any extensions.
> +
> +        Or, alternatively, a variant of TorBrowser that works like any
> +        other UNIX program and doesn't expect you to run it from a
> +        bundle.
> +
> +        It will use your default Firefox profile if you're not careful

This sounds dangerous to me. You are already changing the profile location in one of the patches. Couldn't we give it a dedicated directory? I assume people use this browser because they want privacy that they can't get with their "normal" Firefox profile. I also don't think the `longDescription` is a place to bury the user guide to using this package.
