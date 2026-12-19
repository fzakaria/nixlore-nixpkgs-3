From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] redisinsight: 3.6.0 -> 3.12.0
Date: Sat, 19 Dec 2026 12:34:00 +0000
Message-ID: <553443.rc4987854145@nixpkgs.nixlore.dev>
In-Reply-To: <553443.rc4984307620@nixpkgs.nixlore.dev>
References: <553443@nixpkgs.nixlore.dev> <553443.rc4984307620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553443#discussion_r4987854145
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/redisinsight/package.nix b/pkgs/by-name/re/redisinsight/package.nix
> @@ -83,28 +74,18 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    rm -r "$npm_config_cache"
>      cd redisinsight
> -    yarnOfflineCache="$innerOfflineCache" yarnConfigHook
> -    cd api
> -    yarnOfflineCache="$apiOfflineCache" yarnConfigHook
> -    cd ../..
> +    npmDeps="$innerOfflineCache" npmConfigHook
> +    npm run postinstall

I'm unable to reproduce this? May I see the setup that caused the issue for you?
