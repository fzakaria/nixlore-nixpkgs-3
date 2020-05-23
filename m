From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtklp: init at 1.3.4
Date: Sat, 23 May 2020 10:13:05 +0000
Message-ID: <82249.rc429533497@nixpkgs.nixlore.dev>
In-Reply-To: <82249.patch.1a4033b73c9d@nixpkgs.nixlore.dev>
References: <82249@nixpkgs.nixlore.dev> <82249.patch.1a4033b73c9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82249#discussion_r429533497
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/gtklp/default.nix b/pkgs/tools/misc/gtklp/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    pkgconfig
> +  ];
> +
> +  buildInputs = [
> +    autoconf
> +    automake

Put `autoreconfHook` in `nativeBuildInputs` instead of these two.
