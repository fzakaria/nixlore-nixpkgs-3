From: "mpickering" <mpickering@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] futhark: init at 0.6.2
Date: Sun, 22 Jul 2018 11:10:24 +0000
Message-ID: <43865.rc204236462@nixpkgs.nixlore.dev>
In-Reply-To: <43865@nixpkgs.nixlore.dev>
References: <43865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43865#discussion_r204236462
X-GitHub-Login: mpickering
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/futhark/update b/pkgs/development/compilers/futhark/update
> @@ -0,0 +1,15 @@
> [...]
> +if cabal2nix "$src" --hpack > tmp.nix; then
> +	mv tmp.nix package.nix
> +else
> +	rm tmp.nix
> +	exit 1
> +fi
> +
> +echo Updated package.nix file successfully

I feel like if you have to use this script then it should be packaged properly and automatically run on whatever `src` you choose rather than just living in the directory.
