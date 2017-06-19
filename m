From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] concat: init
Date: Mon, 19 Jun 2017 07:46:34 +0000
Message-ID: <26699.rc122639514@nixpkgs.nixlore.dev>
In-Reply-To: <26699.patch.1e6aa30784c3@nixpkgs.nixlore.dev>
References: <26699@nixpkgs.nixlore.dev> <26699.patch.1e6aa30784c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26699#discussion_r122639514
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
> @@ -167,4 +167,30 @@ rec {
> [...]
> +  # Combine a list of derivations using symlinks.  Paths in later derivations
> +  # take precedence over earlier ones.
> +  #
> +  # Example: create wrapper but retain all other files (man pages etc.)
> +  #
> +  # {
> +  #   nixpkgs.config.packageOverrides = super: {
> +  #     hello = pkgs.concat "hello" [

As this function is added to a rather big namespace, a more distinctive name is useful.
How about `pkgs.concatPackages`?
