From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rubberband: separateDebugInfo
Date: Sat, 19 Dec 2026 14:03:51 +0000
Message-ID: <604611.rc4988205264@nixpkgs.nixlore.dev>
In-Reply-To: <604611.rc4987910596@nixpkgs.nixlore.dev>
References: <604611@nixpkgs.nixlore.dev> <604611.rc4987910596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604611#discussion_r4988205264
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rubberband/package.nix b/pkgs/by-name/ru/rubberband/package.nix
> @@ -74,6 +74,7 @@ stdenv.mkDerivation (finalAttrs: {
>    ];
>  
>    doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
> +  separateDebugInfo = true;

Nothing you’ve said has convinced me that this should be done. Debug symbols are really only useful for people who are actively debugging and know what they’re looking for—that’s not the typical use case. In my view, you’re unnecessarily bloating a package—which could potentially be used by millions—just for the sake of a handful of people. If you ever need to debug `rubberband`, the approach is straightforward: enable the debug symbols, see what’s happening, and use that information to fix the bug. There’s no need for them to be included all the time, and certainly no need to distribute them to everyone.
