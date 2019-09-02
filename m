From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add mastodon package and module
Date: Mon, 02 Sep 2019 10:28:33 +0000
Message-ID: <60788.rc319899859@nixpkgs.nixlore.dev>
In-Reply-To: <60788@nixpkgs.nixlore.dev>
References: <60788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60788#discussion_r319899859
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mastodon/update.nix b/pkgs/servers/mastodon/update.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +let
> +  # until submodules support gets merged
> +  bundix_with_submodules = bundix.overrideAttrs (attrs: {
> +    src = fetchFromGitHub {
> +      owner = "petabyteboy";
> +      repo = "bundix";
> +      rev = "feature/submodules";

Should be pinned to a SHA (or, preferably, just patch upstream Bundix with `fetchpatch`). As it stands, this is not reproducible.
