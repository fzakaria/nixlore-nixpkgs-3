From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nghttp2: 1.19.0 -> 1.20.0
Date: Thu, 16 Mar 2017 18:00:55 +0000
Message-ID: <23944.rc106489731@nixpkgs.nixlore.dev>
In-Reply-To: <23944.rc106313094@nixpkgs.nixlore.dev>
References: <23944@nixpkgs.nixlore.dev> <23944.rc106313094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23944#discussion_r106489731
X-GitHub-Login: c0bw3b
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

SystemD is useful for `nghttpx` binary to support being instrumented with a unit service, which would open the door to a future service module.
But I agree it should be conditional on `stdenv.isLinux`. I will correct that.

@Mic92 : having two derivation would not be much more practical and it was already reversed in the past by edolstra in favor of a single multi-output derivation.
