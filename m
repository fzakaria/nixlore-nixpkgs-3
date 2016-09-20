From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xsel: 1.2.0 -> git-2016-09-02
Date: Tue, 20 Sep 2016 08:01:56 +0000
Message-ID: <18774.rc79554738@nixpkgs.nixlore.dev>
In-Reply-To: <18774.patch.4a4fd2747cb3@nixpkgs.nixlore.dev>
References: <18774@nixpkgs.nixlore.dev> <18774.patch.4a4fd2747cb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18774#discussion_r79554738
X-GitHub-Login: rasendubi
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

`git` now is a part of the name. Change version to `2016-09-02-git` instead.
