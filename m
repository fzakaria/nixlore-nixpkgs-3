From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] treewide: cross-fixes (memcached, opendkim, gdb, tcl, xorg*)
Date: Wed, 12 Dec 2018 02:17:13 +0000
Message-ID: <51893.rc240861970@nixpkgs.nixlore.dev>
In-Reply-To: <51893.rc240849660@nixpkgs.nixlore.dev>
References: <51893@nixpkgs.nixlore.dev> <51893.rc240849660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51893#discussion_r240861970
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -98,7 +98,7 @@ rec {
>        in
>          if final.parsed.kernel.name == pkgs.stdenv.hostPlatform.parsed.kernel.name &&
>             (final.parsed.cpu.name == pkgs.stdenv.hostPlatform.parsed.cpu.name ||
> -            (final.platform.isi686 && pkgs.stdenv.hostPlatform.isx86_64))
> +            ((final.platform.isi686 or false) && (pkgs.stdenv.hostPlatform.isx86_64 or false)))

Actually, because we want to eventually support WSL, we may want to not do this at all. WSL runs on x86-64 but will not run i686 binaries (https://github.com/Microsoft/WSL/issues/2468).
