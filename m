From: "bb010g" <bb010g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jq: build from Git tag (instead of dist tarball)
Date: Tue, 19 Jan 2021 21:09:15 +0000
Message-ID: <71375.rc560497185@nixpkgs.nixlore.dev>
In-Reply-To: <71375.rc560491403@nixpkgs.nixlore.dev>
References: <71375@nixpkgs.nixlore.dev> <71375.rc560491403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71375#discussion_r560497185
X-GitHub-Login: bb010g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/jq/default.nix b/pkgs/development/tools/jq/default.nix
> @@ -1,44 +1,98 @@
> [...]
> +# features
> +# (enabling Valgrind checks for testing severly increases build time)
> +, enableValgrindChecks ? false
> +, less ? null, valgrind ? null, which ? null
> +}:
> +
> +assert enableValgrindChecks -> valgrind != null;
> +assert enableValgrindChecks -> which != null;

Isn't this pattern meant for `callPackage` on the file's expression from scopes that don't necessarily have optional package arguments present, though? Destructuring attrset arguments eagerly check for their named parameters. Admittedly, it's a niche case, but without an overall style decision in Nixpkgs I'd prefer to keep with the usual style (that has minor technical merits).

The assertions are there for clearer error messages, and are a pattern (to some extent) throughout Nixpkgs too AFAIK.

Thanks for reminding me to take a look at `less`, not sure actually why that's there at the moment.
