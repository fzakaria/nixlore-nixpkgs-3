From: "benmccann" <benmccann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.{mcap,mcap-protobuf-support}: init
Date: Mon, 14 Dec 2026 17:35:16 +0000
Message-ID: <560364.rc4917355468@nixpkgs.nixlore.dev>
In-Reply-To: <560364.patch.bd1f182e4e2e@nixpkgs.nixlore.dev>
References: <560364@nixpkgs.nixlore.dev> <560364.patch.bd1f182e4e2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560364#discussion_r4917355468
X-GitHub-Login: benmccann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214173516.425V_Islp9VKVPhyBOW7dCNNh_ItmwEUYYMzuw0neWU@z>

> diff --git a/pkgs/development/python-modules/mcap/default.nix b/pkgs/development/python-modules/mcap/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +  pytestCheckHook,
> +  setuptools,
> +  zstandard,
> +}:
> +
> +let
> +  version = "1.4.0";
> +  fixturesRef = "refs/tags/releases/python/mcap/v${version}";

 fixturesRef uses the let binding version, not finalAttrs.version. An override of the version won't update it or the changelog on line 71.
