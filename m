From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jq: Fix CVE-2015-8863 and CVE-2016-4074
Date: Sun, 25 Sep 2016 13:10:33 +0000
Message-ID: <18908.rc80381731@nixpkgs.nixlore.dev>
In-Reply-To: <18908.rc80371149@nixpkgs.nixlore.dev>
References: <18908@nixpkgs.nixlore.dev> <18908.rc80371149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18908#discussion_r80381731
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

Hmm, I see. In that case it could make sense to use the master. But we should review the changes in master and do some tests before using that version. Do you know why 1.6 is delayed? Is that due to a bug that could be a dealbreaker?
