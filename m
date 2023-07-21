From: "TyberiusPrime" <TyberiusPrime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Overlays: allow overlays to be specified as a file
Date: Fri, 21 Jul 2023 11:52:38 +0000
Message-ID: <28228.rc1270590824@nixpkgs.nixlore.dev>
In-Reply-To: <28228.rc177129217@nixpkgs.nixlore.dev>
References: <28228@nixpkgs.nixlore.dev> <28228.rc177129217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28228#discussion_r1270590824
X-GitHub-Login: TyberiusPrime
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

6 years later, I do second solsons opinion on this, that only works on strings, not actual paths.
