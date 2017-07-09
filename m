From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libargon2: init at 20161029
Date: Sun, 09 Jul 2017 21:44:41 +0000
Message-ID: <27264.rc126316172@nixpkgs.nixlore.dev>
In-Reply-To: <27264.rc126315257@nixpkgs.nixlore.dev>
References: <27264@nixpkgs.nixlore.dev> <27264.rc126315257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27264#discussion_r126316172
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libargon2/default.nix b/pkgs/development/libraries/libargon2/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  patches = [ ./pkgconfig.patch ];
> +
> +  installPhase = ''
> +    mkdir -p $out
> +    make install PREFIX=$out
> +    mkdir -p $out/lib/pkgconfig
> +    cat <(echo -e "prefix=$out\nversion=${version}") libargon2.pc > $out/lib/pkgconfig/libargon2.pc

Working on it. I'm not very familiar with pkgconfig though, and I don't see other packages dealing with this at all, so I'm not sure what to do.
