From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] picotts: init at 2018-10-19
Date: Tue, 12 Mar 2019 14:04:32 +0000
Message-ID: <57486.rc264694529@nixpkgs.nixlore.dev>
In-Reply-To: <57486.patch.419d38f774ea@nixpkgs.nixlore.dev>
References: <57486@nixpkgs.nixlore.dev> <57486.patch.419d38f774ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57486#discussion_r264694529
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/picotts/default.nix b/pkgs/tools/audio/picotts/default.nix
> @@ -0,0 +1,23 @@
> +{ stdenv, fetchFromGitHub, autoconf, automake, libtool, popt }:
> +
> +stdenv.mkDerivation {
> +  name = "picotts-2018-10-19";

```suggestion
  name = "picotts-unstable-2018-10-19";
```

https://nixos.org/nixpkgs/manual/#sec-package-naming
> If a package is not a release but a commit from a repository, then the version part of the name must be the date of that (fetched) commit. The date must be in "YYYY-MM-DD" format. Also append "unstable" to the name - e.g., "pkgname-unstable-2014-09-23".
