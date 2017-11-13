From: "karolchmist" <karolchmist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotty: init at 0.4.0-RC1
Date: Mon, 13 Nov 2017 13:13:15 +0000
Message-ID: <31478.rc150534106@nixpkgs.nixlore.dev>
In-Reply-To: <31478.rc150237656@nixpkgs.nixlore.dev>
References: <31478@nixpkgs.nixlore.dev> <31478.rc150237656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31478#discussion_r150534106
X-GitHub-Login: karolchmist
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

Fixed by moving to a new `shared` folder.
