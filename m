From: "aij" <aij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmrig{,-proxy}: 2.14.4 -> 3.0.0, add build options customization
Date: Sun, 23 Feb 2020 23:18:35 +0000
Message-ID: <66646.rc383049054@nixpkgs.nixlore.dev>
In-Reply-To: <66646.patch.bfad16908b6e@nixpkgs.nixlore.dev>
References: <66646@nixpkgs.nixlore.dev> <66646.patch.bfad16908b6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66646#discussion_r383049054
X-GitHub-Login: aij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/xmrig/default.nix b/pkgs/applications/misc/xmrig/default.nix
> @@ -1,20 +1,36 @@
> [...]
> +  cmakeFlags = []
> +    ++ lib.optional (!http) "-DWITH_HTTP=OFF"
> +    ++ lib.optional (!tls) "-DWITH_TLS=OFF"
> +    ++ lib.optional ((lib.count(a: a == "cryptonight-lite")  algo) == 0) "-DWITH_CN_LITE=OFF"
> +    ++ lib.optional ((lib.count(a: a == "cryptonight-heavy") algo) == 0) "-DWITH_CN_HEAVY=OFF"
> +    ++ lib.optional ((lib.count(a: a == "cryptonight-pico")  algo) == 0) "-DWITH_CN_PICO=OFF"
> +    ++ lib.optional ((lib.count(a: a == "cryptonight-gpu")   algo) == 0) "-DWITH_CN_GPU=OFF"
> +    ++ lib.optional ((lib.count(a: a == "randomx")           algo) == 0) "-DWITH_RANDOMX=OFF"

It would be better if this would fail for unknown `algo` values, so that typos would result in errors instead of silently being ignored.

Also, I think explicitly passing `=ON` or `=OFF` would be better in case upstream defaults change in the future.
