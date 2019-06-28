From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: add mapDir and mapDirFiles
Date: Fri, 28 Jun 2019 21:00:40 +0000
Message-ID: <63871.rc298746400@nixpkgs.nixlore.dev>
In-Reply-To: <63871.rc298723323@nixpkgs.nixlore.dev>
References: <63871@nixpkgs.nixlore.dev> <63871.rc298723323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63871#discussion_r298746400
X-GitHub-Login: deliciouslytyped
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

I fixed that and also the name in default.nix
