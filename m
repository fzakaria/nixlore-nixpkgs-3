From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uq: init at 2018-05-27
Date: Sat, 24 Aug 2019 11:49:44 +0000
Message-ID: <67380.rc317355220@nixpkgs.nixlore.dev>
In-Reply-To: <67380.patch.c11fd45c244b@nixpkgs.nixlore.dev>
References: <67380@nixpkgs.nixlore.dev> <67380.patch.c11fd45c244b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67380#discussion_r317355220
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/uq/default.nix b/pkgs/misc/uq/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +, lib
> +, fetchFromGitHub
> +, rustPlatform
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "uq";
> +  version = "2018-05-27";

> If a package is not a release but a commit from a repository, then the version part of the name must be the date of that (fetched) commit. The date must be in "YYYY-MM-DD" format. Also append "unstable" to the name - e.g., "pkgname-unstable-2014-09-23". 

Alternatively you could ask upstream for a release.
