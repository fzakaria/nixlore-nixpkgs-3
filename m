From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchgit: add tag argument
Date: Mon, 26 Nov 2018 09:19:32 +0000
Message-ID: <50492.rc236172691@nixpkgs.nixlore.dev>
In-Reply-To: <50492.patch.46dca0121474@nixpkgs.nixlore.dev>
References: <50492@nixpkgs.nixlore.dev> <50492.patch.46dca0121474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50492#discussion_r236172691
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -315,6 +315,23 @@ rec {
> [...]
> +
> +     Type: string -> string
> +
> +     Example:
> +       escapeUriSegment "foo/bar?baz=qux&quux=quuz#corge"
> +       => "foo%2Fbar%3Fbaz%3Dqux%26quux%3Dquuz%23corge"
> +  */
> +  escapeUriSegment = arg:

This sort of thing should not be done in Nix code because it's slow. You can also do escaping in the builder.
