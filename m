From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xsel: 1.2.0 -> git-2016-09-02
Date: Wed, 21 Sep 2016 18:08:38 +0000
Message-ID: <18774.rc79896704@nixpkgs.nixlore.dev>
In-Reply-To: <18774.rc79554738@nixpkgs.nixlore.dev>
References: <18774@nixpkgs.nixlore.dev> <18774.rc79554738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18774#discussion_r79896704
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/xsel/default.nix b/pkgs/tools/misc/xsel/default.nix
> @@ -1,13 +1,22 @@
> [...]
> -  name = "xsel-1.2.0";
> -  src = fetchurl {
> -    url = http://www.vergenet.net/~conrad/software/xsel/download/xsel-1.2.0.tar.gz;
> -    sha256 = "070lbcpw77j143jrbkh0y1v10ppn1jwmjf92800w7x42vh4cw9xr";
> +stdenv.mkDerivation rec {
> +  name = "xsel-${version}";
> +
> +  version = "git-2016-09-02";

Just consulted `doc/coding-conventions.xml`, looks like what I want is `"xsel-unstable-2016-09-02"` as the full name, which probably means I should have name be `"xsel-unstable"` and version be `"2016-09-02"`, since that's how nix would parse the full name.

>  If a package is not a release but a commit from a repository, then the version part of the name _must_ be the date of that (fetched) commit. The date must be in `"YYYY-MM-DD"` format.
> Also append <literal>"unstable"</literal> to the name - e.g., `"pkgname-unstable-2014-09-23"`.
