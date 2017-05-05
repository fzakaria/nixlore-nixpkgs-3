From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: Consolidate tests into one meta job
Date: Fri, 05 May 2017 12:42:44 +0000
Message-ID: <25196.rc114986982@nixpkgs.nixlore.dev>
In-Reply-To: <25196.patch.296753f09474@nixpkgs.nixlore.dev>
References: <25196@nixpkgs.nixlore.dev> <25196.patch.296753f09474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25196#discussion_r114986982
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/release.nix b/lib/tests/release.nix
> @@ -1,40 +1,32 @@
> -{ nixpkgs ? { outPath = (import ../.).cleanSource ../..; revCount = 1234; shortRev = "abcdef"; }
> -, # The platforms for which we build Nixpkgs.
> -  supportedSystems ? [ builtins.currentSystem ]
> -, # Strip most of attributes when evaluating to spare memory usage
> -  scrubJobs ? true
> -}:
> +{ pkgs ? import ((import ../../lib).cleanSource ../..) {} }:

You will have to update the list of attribute given when this expression is imported in `pkgs/top-level/release.nix` to make this evaluate correctly.
