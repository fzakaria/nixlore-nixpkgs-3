From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cartes: init at 3-unstable-2026-12-15
Date: Wed, 16 Dec 2026 05:22:41 +0000
Message-ID: <602816.rc4941195633@nixpkgs.nixlore.dev>
In-Reply-To: <602816.rc4935813151@nixpkgs.nixlore.dev>
References: <602816@nixpkgs.nixlore.dev> <602816.rc4935813151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602816#discussion_r4941195633
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216052241.7GPVJRmnUPET3-YnoSMB8CwFKrP7ZhIQ_2ubQHiuxCQ@z>

> diff --git a/pkgs/by-name/ca/cartes/osmand-icons/default.nix b/pkgs/by-name/ca/cartes/osmand-icons/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +in
> +
> +stdenvNoCC.mkDerivation {
> +  name = "cartes-osmand-icons";
> +  __structuredAttrs = true;
> +  strictDeps = true;
> +
> +  src = fetchFromGitea {

> `fechFromCodeberg` could diverge from `fetchFromGitea` with domain codeberg.org in the future, so I suggest to choose the appropriately named fetcher for this.

I don't think something as extreme as that would happen anytime soon, but okay.

> I don't think it's necessary to use fetchgit now.

We should probably switch back to using `fechFromCodeberg` for those derivations, then.
