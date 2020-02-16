From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: 3.0.2 -> 3.1.0
Date: Sun, 16 Feb 2020 01:23:42 +0000
Message-ID: <79941.rc379867756@nixpkgs.nixlore.dev>
In-Reply-To: <79941.rc379614688@nixpkgs.nixlore.dev>
References: <79941@nixpkgs.nixlore.dev> <79941.rc379614688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79941#discussion_r379867756
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/default.nix b/pkgs/shells/fish/default.nix
> @@ -109,12 +109,8 @@ let
> [...]
> -      # Fixes "Integer 243 in '243 (243)' followed by non-digit" error with systemctl completion.
> -      # https://github.com/fish-shell/fish-shell/issues/5689 (will be included in fish 3.1.0)
> -      (fetchpatch {
> -        url = "https://github.com/fish-shell/fish-shell/commit/c6ec4235136e82c709e8d7b455f7c463f9714b48.patch";
> -        sha256 = "02m6pkhhx6y21csydznsxkbpnwhcpzyz99xgd9ryh7s03v7wbigw";
> -      })
> +      # Fixes compilation on old Apple SDKs
> +      ./old-sdk-compilation.patch

The PR has been merged (and is slated for 3.1.1) so fetching the commit is definitely safe (fetching the PR is safe at this point too, but fetching the commit is just as good).
