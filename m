From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: change fetchCargoTarball default to opt-out
Date: Thu, 13 Feb 2020 04:14:23 +0000
Message-ID: <79978.rc378643055@nixpkgs.nixlore.dev>
In-Reply-To: <79978.patch.ade9c4b09a1c@nixpkgs.nixlore.dev>
References: <79978@nixpkgs.nixlore.dev> <79978.patch.ade9c4b09a1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79978#discussion_r378643055
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/default.nix b/pkgs/build-support/rust/default.nix
> @@ -17,7 +17,7 @@
>    # Please set to true on any Rust package updates. Once all packages set this
>    # to true, we will delete and make it the default. For details, see the Rust
>    # section on the manual and ./README.md.
> -, legacyCargoFetcher ? true
> +, legacyCargoFetcher ? false

This is the actual change on the PR.  Once merged I'll send another one updating the manual and deleting this doc comment.

Since the PR is so big and likely to generate merge conflicts as others submit PRs bumping Rust applications, for now I've just stuck to a diff that can be programmatically regenerated after a hard reset to origin/master, though I could make the sed smarter.
