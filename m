From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] twolame: init at 2017-09-27
Date: Sat, 30 Sep 2017 13:43:50 +0000
Message-ID: <29914.rc142006454@nixpkgs.nixlore.dev>
In-Reply-To: <29914.patch.6024b7abe8ef@nixpkgs.nixlore.dev>
References: <29914@nixpkgs.nixlore.dev> <29914.patch.6024b7abe8ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29914#discussion_r142006454
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/twolame/default.nix b/pkgs/development/libraries/twolame/default.nix
> @@ -0,0 +1,30 @@
> +{ stdenv, fetchFromGitHub
> +, autoreconfHook, pkgconfig, libsndfile }:
> +
> +stdenv.mkDerivation rec {
> +
> +  name = "twolame-${version}";
> +  version = "git-2017-09-27";

https://nixos.org/nixpkgs/manual/#sec-package-naming

> The version part of the name attribute must start with a digit (following a dash) — e.g., "hello-0.3.1rc2".
> If a package is not a release but a commit from a repository, then the version part of the name must be the date of that (fetched) commit. The date must be in "YYYY-MM-DD" format. Also append "unstable" to the name - e.g., "pkgname-unstable-2014-09-23".
