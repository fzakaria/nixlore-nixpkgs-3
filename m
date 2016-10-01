From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] fava: init at 1.0
Date: Sat, 01 Oct 2016 14:12:31 +0000
Message-ID: <15785.rc81450779@nixpkgs.nixlore.dev>
In-Reply-To: <15785.rc81450043@nixpkgs.nixlore.dev>
References: <15785@nixpkgs.nixlore.dev> <15785.rc81450043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15785#discussion_r81450779
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/fava/default.nix b/pkgs/applications/office/fava/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +
> +let
> +
> +  # We're building beancount here as dependency-only package because fava 0.3.0
> +  # depends on beancount-2.0b2, but beancount as in pkgs.beancount is from the
> +  # master branch of the beancount repository (as the maintainer does not
> +  # release versions).
> +  beancount = python3Packages.buildPythonPackage rec {

In this case an application, IMO, as it is required as dependency of `fava` - not completely sure, though.
