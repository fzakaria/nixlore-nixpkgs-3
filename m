From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geckodriver: use devel version with slog fix
Date: Mon, 26 Feb 2018 23:43:22 +0000
Message-ID: <35507.rc170773610@nixpkgs.nixlore.dev>
In-Reply-To: <35507.patch.f679e7fa9041@nixpkgs.nixlore.dev>
References: <35507@nixpkgs.nixlore.dev> <35507.patch.f679e7fa9041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35507#discussion_r170773610
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/geckodriver/default.nix b/pkgs/development/tools/geckodriver/default.nix
> @@ -1,20 +1,24 @@
> [...]
>  , rustPlatform
>  }:
>  
>  with rustPlatform; 
>  
>  buildRustPackage rec {
> -  version = "0.19.1";
> +  version = "0.19.x-devel";

From <https://nixos.org/nixpkgs/manual/#sec-package-naming>:

> If a package is not a release but a commit from a repository, then the version part of the name must be the date of that (fetched) commit. The date must be in "YYYY-MM-DD" format. Also append "unstable" to the name - e.g., "pkgname-unstable-2014-09-23".
