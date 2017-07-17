From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Make cross compilation elegant
Date: Mon, 17 Jul 2017 23:56:41 +0000
Message-ID: <26805.rc127855342@nixpkgs.nixlore.dev>
In-Reply-To: <26805.patch.469fd8983276@nixpkgs.nixlore.dev>
References: <26805@nixpkgs.nixlore.dev> <26805.patch.469fd8983276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26805#discussion_r127855342
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/setup-hook.sh b/pkgs/build-support/cc-wrapper/setup-hook.sh
> @@ -1,45 +1,76 @@
> [...]
> +case $offset in
> +    -2) ENV_PREFIX="BUILD_";;
> +    -1) ENV_PREFIX="";;
> +    0)  ENV_PREFIX="TARGET_";;
> +    *)  return;; # CC wrapper not used in canonical way
> +esac
> +
> +# We need to mangle names for hygine, but also take parameters/overrides from

hygiene
