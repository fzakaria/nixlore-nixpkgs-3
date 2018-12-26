From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] gawkextlib: init at unstable
Date: Wed, 26 Dec 2018 23:16:19 +0000
Message-ID: <51721.rc244059958@nixpkgs.nixlore.dev>
In-Reply-To: <51721.patch.5977631bae5d@nixpkgs.nixlore.dev>
References: <51721@nixpkgs.nixlore.dev> <51721.patch.5977631bae5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51721#discussion_r244059958
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/gawk/gawkextlib.nix b/pkgs/tools/text/gawk/gawkextlib.nix
> @@ -0,0 +1,80 @@
> [...]
> +  src = fetchgit {
> +    url = "git://git.code.sf.net/p/gawkextlib/code";
> +    rev = "9a8454c2d10cc97b529620f19cb696d48a6254fe";
> +    sha256 = "04sp1xdwfi2rjxzm1f1sivm0b6sg7l06wc9q9flixfy5qyc7j82q";
> +  };
> +
> +  nativeBuildInputs = [ autoconf automake autoreconfHook pkgconfig texinfo gettext
> +    rapidjson gd shapelib libharu lmdb gmp mpfr postgresql hiredis expat

Most items in this list don't belong to `nativeBuildInputs`.
