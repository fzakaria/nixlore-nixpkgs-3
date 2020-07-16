From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] g933-utils: init at unstable-2019-08-04
Date: Thu, 16 Jul 2020 00:51:41 +0000
Message-ID: <85398.rc455446614@nixpkgs.nixlore.dev>
In-Reply-To: <85398.r449433475@nixpkgs.nixlore.dev>
References: <85398@nixpkgs.nixlore.dev> <85398.r449433475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85398#discussion_r455446614
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/g933-utils/default.nix b/pkgs/os-specific/linux/g933-utils/default.nix
> @@ -0,0 +1,26 @@
> +{ stdenv, fetchFromGitHub, rustPlatform, udev, pkgconfig }:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "g933-utils";
> +  version = "0.13";

From the nixpkgs manual:
> If a package is not a release but a commit from a repository, then the version part of the name must be the date of that (fetched) commit. The date must be in "YYYY-MM-DD" format. Also append "unstable" to the name - e.g., "pkgname-unstable-2014-09-23". 
```suggestion
  pname = "g933-utils-unstable";
  version = "2019-08.04";
```
