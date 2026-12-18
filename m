From: "asleepyskye" <asleepyskye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rauthy: 0.38.3 -> 0.38.4
Date: Fri, 18 Dec 2026 14:11:44 +0000
Message-ID: <603945.rc4978509164@nixpkgs.nixlore.dev>
In-Reply-To: <603945.patch.4ce173b081a4@nixpkgs.nixlore.dev>
References: <603945@nixpkgs.nixlore.dev> <603945.patch.4ce173b081a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603945#discussion_r4978509164
X-GitHub-Login: asleepyskye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rauthy/package.nix b/pkgs/by-name/ra/rauthy/package.nix
> @@ -61,6 +62,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
>    };
>  
>    preBuild = ''
> +    # Generate the translation bundles before building the frontend and server.
> +    cargo run --offline --locked -p rauthy-i18n-prep --features rauthy-i18n/__i18n-prep
> +

Could this be moved to below the other cargo run command, additionally matching the format of that command (adding the --jobs and --profile flags and switching the -p to --bin)?

(I also believe the --features flag isn't needed)
