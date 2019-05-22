From: "bfortz" <bfortz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lbdb: fix build for 0.48.1
Date: Wed, 22 May 2019 06:06:50 +0000
Message-ID: <61795.rc286325051@nixpkgs.nixlore.dev>
In-Reply-To: <61795.rc286050879@nixpkgs.nixlore.dev>
References: <61795@nixpkgs.nixlore.dev> <61795.rc286050879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61795#discussion_r286325051
X-GitHub-Login: bfortz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/lbdb/default.nix b/pkgs/tools/misc/lbdb/default.nix
> @@ -7,15 +7,17 @@
> [...]
> -  src = fetchurl {
> -    url = "http://www.spinnaker.de/lbdb/download/lbdb_${version}.tar.gz";
> -    sha256 = "1gr5l2fr9qbdccga8bhsrpvz6jxigvfkdxrln9wyf2xpps5cdjxh";
> +  src = fetchFromGitHub {
> +		owner = "bfortz";
> +		repo = "lbdb";
> +		rev = "${version}";
> +    sha256 = "1ldh82pzm4677wyxxqi18l8m1cm3n5sbllscx4pjnjwza8hg9g4m";

Thanks for this, clean solution! (I'm learning every day...)
