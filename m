From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nghttp2: 1.19.0 -> 1.20.0
Date: Thu, 16 Mar 2017 18:33:04 +0000
Message-ID: <23944.rc106497955@nixpkgs.nixlore.dev>
In-Reply-To: <23944.rc106313094@nixpkgs.nixlore.dev>
References: <23944@nixpkgs.nixlore.dev> <23944.rc106313094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23944#discussion_r106497955
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/nghttp2/default.nix b/pkgs/development/libraries/nghttp2/default.nix
> @@ -17,27 +17,37 @@ with { inherit (stdenv.lib) optional; };
> [...]
> +    sha256 = "fb29d0500b194f11680203aed21aafab241063ec1397cc51ab5cc0957341141b";
>    };
>  
>    outputs = [ "out" "dev" "lib" ];
>  
>    nativeBuildInputs = [ pkgconfig ];
> -  buildInputs = [ openssl libev zlib libcares ]
> +  buildInputs = [ openssl libev zlib c-ares systemd.dev ]

@c0bw3b conditional inclusion still leads to a dependency cycle on linux:

```
nix-shell -p nghttp2 --show-trace                                           
error: while evaluating the attribute ‘nativeBuildInputs’ of the derivation ‘shell’ at /etc/nixos/nixpkgs/pkgs/build-support/trivial-builders.nix:7:14:
while evaluating the attribute ‘nativeBuildInputs’ of the derivation ‘nghttp2-1.20.0’ at /etc/nixos/nixpkgs/pkgs/development/libraries/nghttp2/default.nix:19:3:
while evaluating the attribute ‘configureFlags’ of the derivation ‘systemd-232’ at /etc/nixos/nixpkgs/pkgs/os-specific/linux/systemd/default.nix:13:3:
while evaluating the attribute ‘nativeBuildInputs’ of the derivation ‘kbd-2.0.3’ at /etc/nixos/nixpkgs/pkgs/os-specific/linux/kbd/default.nix:4:3:
while evaluating the attribute ‘autoconf’ of the derivation ‘hook’ at /etc/nixos/nixpkgs/pkgs/build-support/trivial-builders.nix:7:14:
while evaluating the attribute ‘nativeBuildInputs’ of the derivation ‘autoconf-2.69’ at /etc/nixos/nixpkgs/pkgs/development/tools/misc/autoconf/default.nix:4:3:
while evaluating the attribute ‘src’ of the derivation ‘gnum4-1.4.18’ at /etc/nixos/nixpkgs/pkgs/development/tools/misc/gnum4/default.nix:4:3:
while evaluating the attribute ‘nativeBuildInputs’ of the derivation ‘m4-1.4.18.tar.bz2’ at /etc/nixos/nixpkgs/pkgs/build-support/fetchurl/default.nix:96:3:
while evaluating the attribute ‘propagatedNativeBuildInputs’ of the derivation ‘curl-7.53.1’ at /etc/nixos/nixpkgs/pkgs/tools/networking/curl/default.nix:24:3:
infinite recursion encountered, at undefined position
```
