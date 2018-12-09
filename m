From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] allow extending lib with an overlay
Date: Sun, 09 Dec 2018 22:10:13 +0000
Message-ID: <51797.rc240055736@nixpkgs.nixlore.dev>
In-Reply-To: <51797.r182997443@nixpkgs.nixlore.dev>
References: <51797@nixpkgs.nixlore.dev> <51797.r182997443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51797#discussion_r240055736
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/default.nix b/lib/default.nix
> @@ -7,6 +7,9 @@ let
> 
>    inherit (import ./fixed-points.nix {}) makeExtensible;
> 
> +  # Allow extending lib by specifying an overlay file.
> +  finalLib = lib.try (lib.fix (lib.extends (import <lib-overlay>) (self: lib))) lib;

This defeats the split between for example `pkgs/top-level/impure.nix` and `pkgs/top-level/default.nix`.
Pinning Nix expressions only works because Nixpkgs (a) provides pure versions of things or (b) lets the caller set the argument instead of an impure default. This not only breaks (a), but also breaks (b).
