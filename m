From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jq: Fix CVE-2015-8863 and CVE-2016-4074
Date: Sat, 24 Sep 2016 23:54:30 +0000
Message-ID: <18908.rc80371149@nixpkgs.nixlore.dev>
In-Reply-To: <18908.patch.c38d3b64e457@nixpkgs.nixlore.dev>
References: <18908@nixpkgs.nixlore.dev> <18908.patch.c38d3b64e457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18908#discussion_r80371149
X-GitHub-Login: fpletz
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

 Why do you fetch the master? For stability it would be more useful to pick the relevant patches from master until there is a new release. You can use `fetchpatch` to avoid committing those to nixpkgs.
