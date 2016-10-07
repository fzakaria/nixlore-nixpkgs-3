From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lf: init at 2016-10-02
Date: Fri, 07 Oct 2016 14:59:20 +0000
Message-ID: <19325.rc82406447@nixpkgs.nixlore.dev>
In-Reply-To: <19325.rc82391088@nixpkgs.nixlore.dev>
References: <19325@nixpkgs.nixlore.dev> <19325.rc82391088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19325#discussion_r82406447
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/lf/default.nix b/pkgs/tools/misc/lf/default.nix
> @@ -0,0 +1,31 @@
> +{ stdenv, buildGoPackage, fetchFromGitHub }:
> +
> +buildGoPackage rec {
> +  name = "lf-unstable-${version}";

I tried to follow the guidelines from the [nixpkgs manual (10.2. Package naming)](https://nixos.org/nixpkgs/manual/#sec-package-naming) which states:

> If a package is not a release but a commit from a repository, then the version part of the name must be the date of that (fetched) commit. The date must be in "YYYY-MM-DD" format. Also append "unstable" to the name - e.g., "pkgname-unstable-2014-09-23".

However, it seems like most packages are ignoring this guideline anyway...
We should therefore probably drop it from the manual.
Any additional opinions / comments?

**Edit:** I just asked at the IRC channel and it seems to be a pretty new rule which explains why most packages aren't appending "unstable" yet.
