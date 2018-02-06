From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] musl-cross, native-musl, cross fixes, oh my!
Date: Tue, 06 Feb 2018 14:02:08 +0000
Message-ID: <34645.rc166307679@nixpkgs.nixlore.dev>
In-Reply-To: <34645.rc166188340@nixpkgs.nixlore.dev>
References: <34645@nixpkgs.nixlore.dev> <34645.rc166188340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34645#discussion_r166307679
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
> @@ -6,16 +6,26 @@
> [...]
> -    "armv6l-linux" = import ./bootstrap-files/armv6l.nix;
> -    "armv7l-linux" = import ./bootstrap-files/armv7l.nix;
> -    "aarch64-linux" = import ./bootstrap-files/aarch64.nix;
> -    "mips64el-linux" = import ./bootstrap-files/loongson2f.nix;
> -  }.${localSystem.system}
> -    or (abort "unsupported platform for the pure Linux stdenv")
> +, bootstrapFiles ?
> +  let table = {

I don't think "config" is  canonical for a a given system/libc pair.  I'm not sure how important that is, but that's why I did things this way.
