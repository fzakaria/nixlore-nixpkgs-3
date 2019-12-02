From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: gdb: Make target-independent and auto-load-safe-path with a wrapper
Date: Mon, 02 Dec 2019 18:23:13 +0000
Message-ID: <74808.rc352753979@nixpkgs.nixlore.dev>
In-Reply-To: <74808.patch.9141785170da@nixpkgs.nixlore.dev>
References: <74808@nixpkgs.nixlore.dev> <74808.patch.9141785170da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74808#discussion_r352753979
X-GitHub-Login: matthewbauer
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

These shouldn't be needed when you don't pass the with-auto-load-safe-path option.
