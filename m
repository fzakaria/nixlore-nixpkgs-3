From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotty: init at 0.4.0-RC1
Date: Fri, 10 Nov 2017 13:44:33 +0000
Message-ID: <31478.rc150237656@nixpkgs.nixlore.dev>
In-Reply-To: <31478.patch.e8c8163f336e@nixpkgs.nixlore.dev>
References: <31478@nixpkgs.nixlore.dev> <31478.patch.e8c8163f336e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31478#discussion_r150237656
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/scala/dotty.nix b/pkgs/development/compilers/scala/dotty.nix
> @@ -0,0 +1,43 @@
> [...]
> +    mkdir -p $out
> +    mv * $out
> +
> +    for p in $out/bin/* ; do
> +      file=$(basename $p)
> +
> +      # no need to wrap common
> +      if [[ "$file" = "common" ]] ; then

This leaks `bin/common` into shared `bin`, which might be a rather common script name!
