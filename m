From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: fix cross compilation
Date: Sat, 04 Jan 2020 17:55:34 +0000
Message-ID: <76915.rc363047020@nixpkgs.nixlore.dev>
In-Reply-To: <76915.patch.f6f8f0b75a40@nixpkgs.nixlore.dev>
References: <76915@nixpkgs.nixlore.dev> <76915.patch.f6f8f0b75a40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76915#discussion_r363047020
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -163,8 +163,10 @@ stdenv.mkDerivation rec {
>    ] ++ optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
>        "--cross-prefix=${stdenv.cc.targetPrefix}"
>        "--enable-cross-compile"
> +      "--pkg-config=pkg-config" # Override ffmpeg's ./configure assumption that pkg-config is prefixed by the architecture. (e.g. aarch64-unknown-linux-gnu-pkg-config)

We should eventually prefix it, though. Fine for now.
