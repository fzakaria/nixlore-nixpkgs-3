From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Platform normalization
Date: Tue, 04 Apr 2017 16:14:53 +0000
Message-ID: <24610.rc109708483@nixpkgs.nixlore.dev>
In-Reply-To: <24610.rc109635113@nixpkgs.nixlore.dev>
References: <24610@nixpkgs.nixlore.dev> <24610.rc109635113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24610#discussion_r109708483
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/systems.nix b/lib/tests/systems.nix
> @@ -0,0 +1,31 @@
> [...]
> +with lib.systems.doubles;
> +
> +let mseteq = x: y: lib.sort lib.lessThan x == lib.sort lib.lessThan y; in
> +
> +{
> +  all = assertTrue (mseteq all (linux ++ darwin ++ cygwin ++ freebsd ++ openbsd ++ netbsd ++ illumos));
> +
> +  arm = assertTrue (mseteq arm [ "armv5tel-linux" "armv6l-linux" "armv7l-linux" "aarch64-linux" ]);

Just as I include `x86_64` in the `x86` family, so I still include `aarch64` in the `arm` one. But the `arm` list there also constrains the word width to 32 bits---that should do the trick.
