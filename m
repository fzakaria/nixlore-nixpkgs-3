From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Sane cross-compiling through bootstrapping
Date: Sat, 14 Jan 2017 00:33:58 +0000
Message-ID: <21268.rc96100303@nixpkgs.nixlore.dev>
In-Reply-To: <21268.patch.33a00cfa6806@nixpkgs.nixlore.dev>
References: <21268@nixpkgs.nixlore.dev> <21268.patch.33a00cfa6806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21268#discussion_r96100303
X-GitHub-Login: shlevy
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

Do we even need these let bindings now?
