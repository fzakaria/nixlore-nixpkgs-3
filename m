From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jq: build from Git tag (instead of dist tarball)
Date: Sun, 08 Dec 2019 18:06:45 +0000
Message-ID: <71375.rc355203959@nixpkgs.nixlore.dev>
In-Reply-To: <71375.rc336724389@nixpkgs.nixlore.dev>
References: <71375@nixpkgs.nixlore.dev> <71375.rc336724389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71375#discussion_r355203959
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/jq/default.nix b/pkgs/development/tools/jq/default.nix
> @@ -1,27 +1,83 @@
> [...]
> +{ stdenv, buildPackages, fetchFromGitHub
> +, oniguruma
> +# installCheck inputs
> +, bundlerApp ? null
> +# features
> +, enableAsan ? false
> +, enableUbsan ? false
> +, enableValgrindChecks ? true

Maybe disable Valgrind checks unconditionally? They also seem resonably easy to override to enabled.
