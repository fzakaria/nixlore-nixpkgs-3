From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustCrate: Add "-r" to cp to make it work under Mac OS
Date: Sat, 28 Mar 2020 16:25:54 +0000
Message-ID: <83488.rc399680814@nixpkgs.nixlore.dev>
In-Reply-To: <83488.patch.782b304dba90@nixpkgs.nixlore.dev>
References: <83488@nixpkgs.nixlore.dev> <83488.patch.782b304dba90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83488#discussion_r399680814
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/build-rust-crate/test/default.nix b/pkgs/build-support/rust/build-rust-crate/test/default.nix
> @@ -94,6 +94,44 @@ let
>          ''
>        );
>  
> +    assertOutputs = { name, crateArgs, expectedFiles, output? null }:

I think we should start adding some "docstring"-like comments to these function (as we do in crate2nix). During the discussion of #83379 I was told that currently it isn't really obvious how they work. I intend to refactor the test runner once all the current PRs have been merged and things have settled down.
