From: "solson" <solson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Overlays: allow overlays to be specified as a file
Date: Mon, 26 Mar 2018 15:17:23 +0000
Message-ID: <28228.rc177129217@nixpkgs.nixlore.dev>
In-Reply-To: <28228.patch.3c5f948611e0@nixpkgs.nixlore.dev>
References: <28228@nixpkgs.nixlore.dev> <28228.patch.3c5f948611e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28228#discussion_r177129217
X-GitHub-Login: solson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/impure.nix b/pkgs/top-level/impure.nix
> @@ -40,18 +40,36 @@ in
> [...]
> -      dirHome = homeDir + "/.config/nixpkgs/overlays";
> -      dirCheck = dir: dir != "" && pathExists (dir + "/.");
> -      overlays = dir:
> -        let content = readDir dir; in
> -        map (n: import (dir + ("/" + n)))
> -          (builtins.filter (n: builtins.match ".*\.nix" n != null || pathExists (dir + ("/" + n + "/default.nix")))
> -            (attrNames content));
> +      isDir = path: pathExists (path + "/.");

Is it just me, or does this not work at all if `path` is actually a path (according to `builtins.typeOf`)? For a string like `"/file.nix"`, it does indeed check `"/file.nix/."` and return `false`, but for a path like `/file.nix`, the `path + "/."` expression just returns `/file.nix` again, and `isDir` returns `true`!

This currently means I can't actually use `<nixpkgs-overlays>` pointing at a file at all, because `isDir` returns `true`, it tries to read the file as a directory, and it crashes.

I found another place in nixpkgs that does its own `isDir` in a seemingly more robust way [here](https://github.com/NixOS/nixpkgs/blob/b760158c283755e5d68a253eca0010262d0b6aa4/lib/filesystem.nix#L39-L43). It may be best to make it a top-level lib function rather than reimplementing it in multiple places.
