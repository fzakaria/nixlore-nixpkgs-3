From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: split desktop app into t3code-desktop and t3code-cli
Date: Sun, 23 Aug 2026 21:03:53 +0000
Message-ID: <555814.rc3839592919@nixpkgs.nixlore.dev>
In-Reply-To: <555814.patch.a96cc52c2bcd@nixpkgs.nixlore.dev>
References: <555814@nixpkgs.nixlore.dev> <555814.patch.a96cc52c2bcd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555814#discussion_r3839592919
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260823210353.gGULm5obF8RGc1ER4gIwLb6VSzKkVicFpEKmbWnW23E@z>

> diff --git a/pkgs/by-name/t3/t3code-desktop/package.nix b/pkgs/by-name/t3/t3code-desktop/package.nix
> @@ -0,0 +1,156 @@
> +{
> +  lib,
> +  stdenv,
> +  symlinkJoin,
> +  makeBinaryWrapper,
> +  copyDesktopItems,
> +  makeDesktopItem,
> +  electron_41,

We should also update electron to supported version, possibly even unpin it if it works, see #555100
