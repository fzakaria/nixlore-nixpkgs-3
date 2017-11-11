From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ibus: 1.5.16 -> 1.5.17, fix
Date: Sat, 11 Nov 2017 14:52:36 +0000
Message-ID: <31094.rc150385239@nixpkgs.nixlore.dev>
In-Reply-To: <31094@nixpkgs.nixlore.dev>
References: <31094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31094#discussion_r150385239
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/wrapper.nix b/pkgs/development/interpreters/python/wrapper.nix
> @@ -1,59 +1,76 @@
> [...]
> -      mkdir -p "$out/bin"
> -
> -      for path in ${stdenv.lib.concatStringsSep " " paths}; do
> -        if [ -d "$path/bin" ]; then
> -          cd "$path/bin"
> -          for prg in *; do
> -            if [ -f "$prg" ]; then
> -              rm -f "$out/bin/$prg"

This is the only functional change between the previous `python3.buildEnv` and this one: if `$path/bin/$prg` is a non-executable file (which is arguably a packaging mistake), `$out/bin/$prg` is not deleted anymore.
