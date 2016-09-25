From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jq: Fix CVE-2015-8863 and CVE-2016-4074
Date: Sun, 25 Sep 2016 05:50:29 +0000
Message-ID: <18908.rc80374579@nixpkgs.nixlore.dev>
In-Reply-To: <18908.rc80371149@nixpkgs.nixlore.dev>
References: <18908@nixpkgs.nixlore.dev> <18908.rc80371149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18908#discussion_r80374579
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/jq/default.nix b/pkgs/development/tools/jq/default.nix
> @@ -1,33 +1,35 @@
> [...]
> +{ stdenv, lib, fetchFromGitHub, autoreconfHook,  oniguruma }:
> +
> +stdenv.mkDerivation rec {
> +  name = "jq-${version}";
> +  version = "something";
> +
> +  # Fix for CVE-2015-8863 is in master,
> +  # but no release has been made since then (latest release was last year)

In this case it seems the 1.6 release is delayed and they are recommending to use master:
- https://github.com/stedolan/jq/issues/1243#issuecomment-249399788
- https://github.com/stedolan/jq/issues/1239#issuecomment-248303846

I also took a closer look at the patches and they are smaller than I thought, so I will investigate if backporting to 1.5 is feasible.
