From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] misc pkgs: Darwin -> Linux cross compilation
Date: Thu, 13 Sep 2018 20:04:40 +0000
Message-ID: <46534.rc217516039@nixpkgs.nixlore.dev>
In-Reply-To: <46534.patch.ab6bbdd5cd2a@nixpkgs.nixlore.dev>
References: <46534@nixpkgs.nixlore.dev> <46534.patch.ab6bbdd5cd2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46534#discussion_r217516039
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel-headers/default.nix b/pkgs/os-specific/linux/kernel-headers/default.nix
> @@ -49,5 +66,13 @@ in {
>    linuxHeaders = common {
>      version = "4.15";
>      sha256 = "0sd7l9n9h7vf9c6gd6ciji28hawda60yj0llh17my06m0s4lf9js";
> +    patches = [
> +       ./no-relocs.patch # for building x86 kernel headers on non-ELF platforms
> +       ./no-dynamic-cc-version-check.patch # so we can use `stdenvNoCC`, see `makeFlags` above
> +       #(fetchpatch { # For building on non-ELF platforms

If something is commented out, can you either include a bit of context on when it can/should be uncommented, or just delete it?
