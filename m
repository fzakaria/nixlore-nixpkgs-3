From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] music-assistant: 2.10.6 -> 2.11.1
Date: Wed, 23 Dec 2026 16:43:58 +0000
Message-ID: <606534.rc5035629655@nixpkgs.nixlore.dev>
In-Reply-To: <606534.patch.cf9779c3d08e@nixpkgs.nixlore.dev>
References: <606534@nixpkgs.nixlore.dev> <606534.patch.cf9779c3d08e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606534#discussion_r5035629655
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223164358.xnrX0tFJCLOJ6neIjbjoC7nlcEL_Z3ptLzaPyu7HT8c@z>

> diff --git a/pkgs/by-name/mu/music-assistant/package.nix b/pkgs/by-name/mu/music-assistant/package.nix
> @@ -75,47 +63,52 @@ let
>    providerDependencies = lib.concatMap (
>      provider: (providerPackages.${provider} pythonPackages)
>    ) providers;
> +
> +  unavailableProviders = [

to assist in skipping copious amounts of tests for providers we don't include.
