From: "bb010g" <bb010g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jq: build from Git tag (instead of dist tarball)
Date: Tue, 19 Jan 2021 21:14:01 +0000
Message-ID: <71375.rc560499665@nixpkgs.nixlore.dev>
In-Reply-To: <71375.rc560491403@nixpkgs.nixlore.dev>
References: <71375@nixpkgs.nixlore.dev> <71375.rc560491403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71375#discussion_r560499665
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

Think I included `less` for `$src/tests/mantest`, but it runs fine without it. Removed.
