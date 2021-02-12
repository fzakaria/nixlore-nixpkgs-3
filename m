From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jq: build from Git tag (instead of dist tarball)
Date: Fri, 12 Feb 2021 01:34:42 +0000
Message-ID: <71375.rc574942206@nixpkgs.nixlore.dev>
In-Reply-To: <71375.patch.2fa23b4b0e9a@nixpkgs.nixlore.dev>
References: <71375@nixpkgs.nixlore.dev> <71375.patch.2fa23b4b0e9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71375#discussion_r574942206
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/jq/default.nix b/pkgs/development/tools/jq/default.nix
> @@ -1,44 +1,98 @@
> [...]
> +{ stdenv, buildPackages, bundlerUpdateScript, fetchFromGitHub, nixosTests
> +, oniguruma
> +# installCheck inputs
> +, bundlerApp ? null
> +# features
> +# (enabling Valgrind checks for testing severly increases build time)
> +, enableValgrindChecks ? false
> +, valgrind ? null, which ? null

```suggestion
, bundlerApp
# features
# (enabling Valgrind checks for testing severly increases build time)
, enableValgrindChecks ? false
, valgrind, which
```
