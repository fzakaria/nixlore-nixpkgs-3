From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sunxi-tools: 20171130 -> 20181113
Date: Sun, 02 Dec 2018 16:19:58 +0000
Message-ID: <51007.rc238104792@nixpkgs.nixlore.dev>
In-Reply-To: <51007.rc236058980@nixpkgs.nixlore.dev>
References: <51007@nixpkgs.nixlore.dev> <51007.rc236058980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51007#discussion_r238104792
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/sunxi-tools/default.nix b/pkgs/development/tools/sunxi-tools/default.nix
> @@ -1,13 +1,13 @@
>  { stdenv, fetchFromGitHub, pkgconfig, libusb, zlib }:
>  
>  stdenv.mkDerivation {
> -  name = "sunxi-tools-20171130";
> +  name = "sunxi-tools-20181113";

Adding `-unstable` at the end of the version number is not good either because we still have a version comparison issue when a package comes back to a stable release number. We had the case recently in #51087.

Anyway, that's a broader issue. Let's not stall this update for this.
