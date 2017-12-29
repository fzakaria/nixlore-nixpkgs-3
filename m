From: "ledif" <ledif@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fastpbkdf2: init at version 1.0.0
Date: Fri, 29 Dec 2017 04:19:44 +0000
Message-ID: <33155.rc159023972@nixpkgs.nixlore.dev>
In-Reply-To: <33155.rc159022638@nixpkgs.nixlore.dev>
References: <33155@nixpkgs.nixlore.dev> <33155.rc159022638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33155#discussion_r159023972
X-GitHub-Login: ledif
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fastpbkdf2/default.nix b/pkgs/development/libraries/fastpbkdf2/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    url = https://github.com/ctz/fastpbkdf2/archive/v1.0.0.tar.gz;
> +    sha256 = "492874e2088dd38cfa74b1b3a99c0b907ecb8da96c656e618353a2e825b8c152";
> +  };
> +  
> +  buildInputs = [ openssl ];
> +
> +  preBuild = ''
> +    makeFlagsArray=(CFLAGS="-std=c99 -O3 -g")

There are many packages that have `-O3` in their `CFLAGS`, but I agree that it may not be portable across different platforms. Do you know of a more portable way to enable optimization in the build?
