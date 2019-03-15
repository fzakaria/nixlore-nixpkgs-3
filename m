From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] odyssey: init at 2019-03-12
Date: Fri, 15 Mar 2019 03:02:17 +0000
Message-ID: <57576.rc265836115@nixpkgs.nixlore.dev>
In-Reply-To: <57576.patch.fef17b195a7d@nixpkgs.nixlore.dev>
References: <57576@nixpkgs.nixlore.dev> <57576.patch.fef17b195a7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57576#discussion_r265836115
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/odyssey/default.nix b/pkgs/tools/misc/odyssey/default.nix
> @@ -0,0 +1,28 @@
> +{ stdenv, fetchFromGitHub, cmake, openssl }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "odyssey";
> +  version = "2019-03-12";

```suggestion
  version = "unstable-2019-03-12";
```

[Nixpkgs manual package naming](https://nixos.org/nixpkgs/manual/#sec-package-naming):
> If a package is not a release but a commit from a repository, then the version part of the name must be the date of that (fetched) commit. The date must be in "YYYY-MM-DD" format. Also append "unstable" to the name - e.g., "pkgname-unstable-2014-09-23".
