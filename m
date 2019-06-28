From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: add mapDir and mapDirFiles
Date: Fri, 28 Jun 2019 19:32:35 +0000
Message-ID: <63871.rc298723323@nixpkgs.nixlore.dev>
In-Reply-To: <63871.patch.be8467f7c709@nixpkgs.nixlore.dev>
References: <63871@nixpkgs.nixlore.dev> <63871.patch.be8467f7c709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63871#discussion_r298723323
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/filesystem.nix b/lib/filesystem.nix
> @@ -42,4 +44,24 @@
> [...]
> +      builtins.mapAttrs (n: v: f (path + ("/" + n)) v) matches;
> +
> +  # mapDirFiles :  f : ( name : String -> type : String -> a )
> +  #             -> { path : Path = a }
> +  # This maps a function `f` over the "regular" files in a directory located at `path`.
> +  # It doesn't recurse over subdirectories.
> +  mapDirFiles = f: path:
> +    mapDir (n: v: v == "regular") (n: v: f n) path;

You renamed `mapDir`, so this won't work anymore
