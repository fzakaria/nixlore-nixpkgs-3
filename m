From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] firefoxPackages.tor-browser: 8.5.6 -> 9.0.4
Date: Sat, 11 Jan 2020 12:44:42 +0000
Message-ID: <77507.rc365519383@nixpkgs.nixlore.dev>
In-Reply-To: <77507.patch.6d2e2b4eac11@nixpkgs.nixlore.dev>
References: <77507@nixpkgs.nixlore.dev> <77507.patch.6d2e2b4eac11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77507#discussion_r365519383
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/packages.nix b/pkgs/applications/networking/browsers/firefox/packages.nix
> @@ -197,8 +197,127 @@ in {
> [...]
> +
> +    meta = (args.meta or {}) // {
> +      description = "A web browser built from TorBrowser source tree";
> +      longDescription = ''
> +        This is a version of TorBrowser with bundle-related patches
> +        reverted.
> +
> +        I.e. it's a variant of Firefox with less fingerprinting and

So, it has bundle related patches reverted and has therefore less fingerprinting surface? I usually hear the argument that you should use the upstream tor browser bundle binary to reduce fingerprinting.

Are we able to point to those patches? I'd be interested to see them but going throught the commits manually suggests that they might not always be on-top of the tree but burried somwhere further down.
