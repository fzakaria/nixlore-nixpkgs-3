From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Sane cross-compiling through bootstrapping
Date: Sat, 14 Jan 2017 02:41:46 +0000
Message-ID: <21268.rc96106752@nixpkgs.nixlore.dev>
In-Reply-To: <21268.rc96100303@nixpkgs.nixlore.dev>
References: <21268@nixpkgs.nixlore.dev> <21268.rc96100303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21268#discussion_r96106752
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/adapters.nix b/pkgs/stdenv/adapters.nix
> @@ -66,12 +66,10 @@ rec {
> [...]
> -            nativeBuildInputsDrvs = map getNativeDrv nativeBuildInputs;
> -            buildInputsDrvs = map getCrossDrv buildInputs;
> -            propagatedBuildInputsDrvs = map getCrossDrv propagatedBuildInputs;
> -            propagatedNativeBuildInputsDrvs = map getNativeDrv propagatedNativeBuildInputs;
> +            nativeBuildInputsDrvs = nativeBuildInputs;
> +            buildInputsDrvs = buildInputs;
> +            propagatedBuildInputsDrvs = propagatedBuildInputs;
> +            propagatedNativeBuildInputsDrvs = propagatedNativeBuildInputs;

Ah, I did this as an intermediate step to break up diff, let me inline. In general, this adapter should shrink a lot / basically go away. Especially once ios becomes less of a special case 😛.
