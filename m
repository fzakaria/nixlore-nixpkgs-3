From: "eldios" <eldios@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ratspeak: 1.1.1 -> 2.0.2
Date: Wed, 23 Dec 2026 11:50:26 +0000
Message-ID: <606033.rc5032046513@nixpkgs.nixlore.dev>
In-Reply-To: <606033.rc5031782541@nixpkgs.nixlore.dev>
References: <606033@nixpkgs.nixlore.dev> <606033.rc5031782541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606033#discussion_r5032046513
X-GitHub-Login: eldios
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223115026.Xfk--xtnI_jk2lDXk838GuNe5FKNaxyt1B7gjmzH19U@z>

> diff --git a/pkgs/by-name/ra/ratspeak-core/package.nix b/pkgs/by-name/ra/ratspeak-core/package.nix
> @@ -32,44 +32,47 @@ let
> [...]
> +  # The protocol crates are path dependencies resolved from sibling checkouts.
> +  # release/dependency-set.json at the release tag names the commit of each one.
> +  siblings = [
> +    (fetchFromGitHub {
> +      name = "rsReticulum";
> +      owner = "ratspeak";
> +      repo = "rsReticulum";
> +      rev = "bff4d6384df2842bc0fd08d6048be19c8b6fc4c4";

Fair enough, I meant that both work in this scenario thus a personal preference 😆
In this case it's the hash itself that protects the content regardless so we're cool.

Anyway switched to tags here: https://github.com/eldios/nixpkgs/commit/674c88314d2641cd54bf7bc33fc208e28f580a9e. 

Ready to be pulled it into the PR 👍🏻
