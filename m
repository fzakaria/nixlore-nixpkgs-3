From: "jokogr" <jokogr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dqlite: 0.2.6 -> 1.0.0
Date: Sun, 08 Sep 2019 15:29:38 +0000
Message-ID: <67955.rc322015582@nixpkgs.nixlore.dev>
In-Reply-To: <67955.rc320014476@nixpkgs.nixlore.dev>
References: <67955@nixpkgs.nixlore.dev> <67955.rc320014476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67955#discussion_r322015582
X-GitHub-Login: jokogr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/sqlite-replication/default.nix b/pkgs/development/libraries/sqlite-replication/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  configureFlags = oldAttrs.configureFlags ++ [
> +      "--enable-replication"
> +      "--disable-amalgamation"
> +      "--disable-tcl"
> +  ];
> +
> +  # TODO: Document how to get these values

These are the commit date and hash, so for `3.29.0+replication3` these would be:
`D 2019-08-19T10:56:12` and `e131dd7676fea1a0e101bfe0f25744bc9c4f9a69` respectively ([source](https://github.com/canonical/sqlite/commit/e131dd7676fea1a0e101bfe0f25744bc9c4f9a69)).

If I remember correctly, I couldn't build it or package it without setting so. Feel free to test if it works without setting those files.
