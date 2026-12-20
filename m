From: "r4v3n6101" <r4v3n6101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xash3d-fwgs: 0-unstable-2026-04-03 -> 0-unstable-2026-12-19
Date: Sun, 20 Dec 2026 18:51:28 +0000
Message-ID: <605102.rc4994478252@nixpkgs.nixlore.dev>
In-Reply-To: <605102.patch.e63368574739@nixpkgs.nixlore.dev>
References: <605102@nixpkgs.nixlore.dev> <605102.patch.e63368574739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605102#discussion_r4994478252
X-GitHub-Login: r4v3n6101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xa/xash3d-fwgs/package.nix b/pkgs/by-name/xa/xash3d-fwgs/package.nix
> @@ -18,28 +18,22 @@
> [...]
> -    postCheckout = ''
> -      cd $out/3rdparty
> -      git submodule update --init --recursive \
> -        MultiEmulator extras/xash-extras gl-wes-v2 gl4es/gl4es \
> -        libbacktrace/libbacktrace library_suffix maintui mainui nanogl \
> -        vgui_support
> -    '';
> +    fetchSubmodules = true;

We don't want every submodule to be pulled. 

See https://github.com/NixOS/nixpkgs/pull/384728#discussion_r2867957100
