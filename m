From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] bcachefs-tools: 1.39.7 -> 1.40.2
Date: Tue, 15 Dec 2026 21:30:18 +0000
Message-ID: <601905.rc4937105096@nixpkgs.nixlore.dev>
In-Reply-To: <601905.patch.78432c2b8309@nixpkgs.nixlore.dev>
References: <601905@nixpkgs.nixlore.dev> <601905.patch.78432c2b8309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601905#discussion_r4937105096
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215213018.sAH1JsYnCGUIDIhUhWZ-vWM-TJwg-vXGwwDt1DEtBTE@z>

> diff --git a/pkgs/by-name/bc/bcachefs-tools/package.nix b/pkgs/by-name/bc/bcachefs-tools/package.nix
> @@ -87,7 +87,6 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    env = {
>      CARGO_BUILD_TARGET = stdenv.hostPlatform.rust.rustcTargetSpec;
> -    "CARGO_TARGET_${stdenv.hostPlatform.rust.cargoEnvVarTarget}_LINKER" = "${stdenv.cc.targetPrefix}cc";

I remember this fixed cross compilation for aarch64-linux. https://github.com/NixOS/nixpkgs/pull/322483
