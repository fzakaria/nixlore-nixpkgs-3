From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix Synergy building on macOS
Date: Sun, 15 Jul 2018 07:20:32 +0000
Message-ID: <43523.rc202533653@nixpkgs.nixlore.dev>
In-Reply-To: <43523.patch.fe69ee86c8a7@nixpkgs.nixlore.dev>
References: <43523@nixpkgs.nixlore.dev> <43523.patch.fe69ee86c8a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43523#discussion_r202533653
X-GitHub-Login: adisbladis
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

I don't like this. How are these files supposed to be maintained and updated?
If this is just a temporary measure and expected to be removed in the next release please add a comment stating so.
