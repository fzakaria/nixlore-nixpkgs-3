From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdrm: build with meson
Date: Sun, 17 Mar 2019 06:37:40 +0000
Message-ID: <57773.rc266226286@nixpkgs.nixlore.dev>
In-Reply-To: <57773.patch.4c77d471e40a@nixpkgs.nixlore.dev>
References: <57773@nixpkgs.nixlore.dev> <57773.patch.4c77d471e40a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57773#discussion_r266226286
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libdrm/default.nix b/pkgs/development/libraries/libdrm/default.nix
> @@ -25,13 +28,15 @@ stdenv.mkDerivation rec {
>    preConfigure = stdenv.lib.optionalString stdenv.isDarwin
>      "echo : \\\${ac_cv_func_clock_gettime=\'yes\'} > config.cache";

This should be removed-- if we're using meson it does nothing :).
