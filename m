From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] guix: init at 1.1.0
Date: Thu, 07 May 2020 17:43:38 +0000
Message-ID: <85463.rc421681053@nixpkgs.nixlore.dev>
In-Reply-To: <85463.patch.53da894468ee@nixpkgs.nixlore.dev>
References: <85463@nixpkgs.nixlore.dev> <85463.patch.53da894468ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85463#discussion_r421681053
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/guile-modules/guile-git/default.nix b/pkgs/development/guile-modules/guile-git/default.nix
> @@ -0,0 +1,53 @@
> +{ stdenv, fetchFromGitHub, fetchFromGitLab, guile, libgit2
> +, autoreconfHook, pkg-config, texinfo
> +}:
> +
> +let
> +  bytestructures = stdenv.mkDerivation rec {

Why did you define this inline and not in its own package?
