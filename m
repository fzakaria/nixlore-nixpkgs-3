From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: gdb: Make target-independent and auto-load-safe-path with a wrapper
Date: Wed, 04 Dec 2019 01:37:42 +0000
Message-ID: <74808.rc353511137@nixpkgs.nixlore.dev>
In-Reply-To: <74808.rc352753979@nixpkgs.nixlore.dev>
References: <74808@nixpkgs.nixlore.dev> <74808.rc352753979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74808#discussion_r353511137
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/gdb/wrapper.nix b/pkgs/development/tools/misc/gdb/wrapper.nix
> @@ -0,0 +1,49 @@
> +{ stdenvNoCC, targetPackages
> +, makeWrapper
> +, gdb-unwrapped
> +, safePaths ? [
> +   # $debugdir:$datadir/auto-load are whitelisted by default by GDB
> +   "$debugdir" "$datadir/auto-load"

Yes thank you I accidentally added them back when I rebased.
