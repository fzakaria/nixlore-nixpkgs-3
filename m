From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] concat: init
Date: Mon, 19 Jun 2017 11:59:32 +0000
Message-ID: <26699.rc122687187@nixpkgs.nixlore.dev>
In-Reply-To: <26699.rc122639514@nixpkgs.nixlore.dev>
References: <26699@nixpkgs.nixlore.dev> <26699.rc122639514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26699#discussion_r122687187
X-GitHub-Login: vcunat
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

~Yes, `lib.concat` already exists (!)~  EDIT: ignore my confusion of namespaces.
