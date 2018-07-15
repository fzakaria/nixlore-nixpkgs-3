From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix Synergy building on macOS
Date: Sun, 15 Jul 2018 13:33:14 +0000
Message-ID: <43523.rc202543375@nixpkgs.nixlore.dev>
In-Reply-To: <43523.rc202533653@nixpkgs.nixlore.dev>
References: <43523@nixpkgs.nixlore.dev> <43523.rc202533653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43523#discussion_r202543375
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/synergy/default.nix b/pkgs/applications/misc/synergy/default.nix
> @@ -14,17 +12,30 @@ stdenv.mkDerivation rec {
> [...]
> +  ] ++ lib.optional stdenv.isDarwin ./respect_macos_arch.patch;
>  
>    patch_gcc6 = fetchpatch {
>      url = https://raw.githubusercontent.com/gentoo/gentoo/20e2bff3697ebf5f291e9907b34aae3074a36b53/dev-cpp/gmock/files/gmock-1.7.0-gcc6.patch;
>      sha256 = "0j3f381x1lf8qci9pfv6mliggl8qs2w05v5lw3rs3gn7aibg174d";
>    };
>  
> +  gmock_zip = fetchurl {

Added a comment noting that it was only related to this version of Synergy.
