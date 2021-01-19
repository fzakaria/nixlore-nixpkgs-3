From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jq: build from Git tag (instead of dist tarball)
Date: Tue, 19 Jan 2021 22:07:19 +0000
Message-ID: <71375.rc560528402@nixpkgs.nixlore.dev>
In-Reply-To: <71375.rc560491403@nixpkgs.nixlore.dev>
References: <71375@nixpkgs.nixlore.dev> <71375.rc560491403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71375#discussion_r560528402
X-GitHub-Login: SuperSandro2000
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

> I'd prefer to keep with the usual style

Usually style is to add an enable flag and use lib.optionals.
