From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mpv: fix lua library paths and clean up
Date: Tue, 27 Feb 2018 17:59:31 +0000
Message-ID: <35885.rc171012100@nixpkgs.nixlore.dev>
In-Reply-To: <35885.patch.c269fc884a8d@nixpkgs.nixlore.dev>
References: <35885@nixpkgs.nixlore.dev> <35885.patch.c269fc884a8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35885#discussion_r171012100
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16541,11 +16541,16 @@ with pkgs;
> [...]
> +    libva      = libva-full;
> +    waylandSupport     = stdenv.isLinux;
> +    alsaSupport        = !stdenv.isDarwin;
> +    pulseSupport       = !stdenv.isDarwin;
> +    rubberbandSupport  = !stdenv.isDarwin;
> +    dvdreadSupport     = !stdenv.isDarwin;
> +    dvdnavSupport      = !stdenv.isDarwin;
> +    drmSupport         = !stdenv.isDarwin;

drmSupport is already disabled.
