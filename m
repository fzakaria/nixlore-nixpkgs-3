From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] way-cooler: Mark as broken
Date: Tue, 02 Jul 2019 12:54:11 +0000
Message-ID: <64138.rc299467139@nixpkgs.nixlore.dev>
In-Reply-To: <64138.patch.bdc7da88c622@nixpkgs.nixlore.dev>
References: <64138@nixpkgs.nixlore.dev> <64138.patch.bdc7da88c622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64138#discussion_r299467139
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/way-cooler/default.nix b/pkgs/applications/window-managers/way-cooler/default.nix
> @@ -107,5 +107,6 @@ in symlinkJoin rec {
>      maintainers = [ maintainers.miltador ];
>      broken = stdenv.hostPlatform.isAarch64; # fails to build wc-bg (on aarch64)
>      platforms = platforms.all;
> +    broken = true;

This is a double definition.
