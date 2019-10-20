From: "bb010g" <bb010g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jq: build from Git tag (instead of dist tarball)
Date: Sun, 20 Oct 2019 23:41:51 +0000
Message-ID: <71375.rc336805218@nixpkgs.nixlore.dev>
In-Reply-To: <71375.rc336724389@nixpkgs.nixlore.dev>
References: <71375@nixpkgs.nixlore.dev> <71375.rc336724389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71375#discussion_r336805218
X-GitHub-Login: bb010g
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

Dropping `enableAsan` and `enableUbsan` sounds good. I'd still be for keeping `enableValgrindChecks` despite the bit of added complexity due to the speedup when debugging the derivation?
