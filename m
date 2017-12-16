From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Tidy up the Coq package sets
Date: Sat, 16 Dec 2017 21:51:50 +0000
Message-ID: <32737.rc157351994@nixpkgs.nixlore.dev>
In-Reply-To: <32737.patch.fcb89df11184@nixpkgs.nixlore.dev>
References: <32737@nixpkgs.nixlore.dev> <32737.patch.fcb89df11184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32737#discussion_r157351994
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/coq-packages.nix b/pkgs/top-level/coq-packages.nix
> @@ -0,0 +1,76 @@
> [...]
> +
> +  filterCoqPackages = coq:
> +    lib.filterAttrsRecursive
> +    (_: p:
> +      let pred =
> +        if p ? meta && p.meta ? compatibleCoqVersions
> +        then p.meta.compatibleCoqVersions
> +        else _: true;

The predicate is equivalent to `p ? meta.compatibleCoqVersions`, and the whole conditional is equivalent to `p.meta.compatibleCoqVersions or (_: true)`.
