From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SDL2: Keep .a files on `dontDisableStatic`; don't move them to $dev; prune .la
Date: Mon, 04 Nov 2019 19:22:12 +0000
Message-ID: <72736.rc342225664@nixpkgs.nixlore.dev>
In-Reply-To: <72736.rc342116114@nixpkgs.nixlore.dev>
References: <72736@nixpkgs.nixlore.dev> <72736.rc342116114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72736#discussion_r342225664
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/SDL2/default.nix b/pkgs/development/libraries/SDL2/default.nix
> @@ -75,9 +75,19 @@ stdenv.mkDerivation rec {
> [...]
> +  # because the `.la` files are not pruned if static libs exist
> +  # (see https://github.com/NixOS/nixpkgs/commit/fd97db43bcb05e37f6bb77f363f1e1e239d9de53)
> +  # and they also don't carry the necessary `-L` paths of their
> +  # X11 dependencies.
> +  # For static linking, it is better to rely on `pkg-config` `.pc`
> +  # files.
>    postInstall = ''
> -    moveToOutput lib/libSDL2main.a "$dev"

You are right.

It seems SDL2 does not quite respect `--disable-static`; it still generates `libSDL2main.a` and `libSDL2_test.a`.

I've force-pushed an `else` branch that deletes them.

It also generates `libSDL2main.la` and `libSDL2_test.la` which are prett useless given that the `.a` files they mention are nonexistent. Should I delete them, or do we not care?

Also, with what comand can I rebuild everything that depends on SDL2, so that I can check if anything used the `libSDL2main.a` that before was in the `$dev` output?
