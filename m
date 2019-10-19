From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jq: build from Git tag (instead of dist tarball)
Date: Sat, 19 Oct 2019 06:18:44 +0000
Message-ID: <71375.rc336724389@nixpkgs.nixlore.dev>
In-Reply-To: <71375.patch.2fa23b4b0e9a@nixpkgs.nixlore.dev>
References: <71375@nixpkgs.nixlore.dev> <71375.patch.2fa23b4b0e9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71375#discussion_r336724389
X-GitHub-Login: Mic92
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

I would rather prefer to not having to maintain these feature flags.
`enableValgrindChecks` seems to have no impact on the runtime closure size.
`enableAsan` and `enableUbsan` are mostly useful for development/debugging; users/developers who wish to enable those, can as well add an override to extend `configureFlags`.
This would make the nix expression less complex.
