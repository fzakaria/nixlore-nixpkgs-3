From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wine: 3.0.2 -> 3.0.3, 3.17 -> 3.18
Date: Sat, 13 Oct 2018 17:53:00 +0000
Message-ID: <46738.rc224967108@nixpkgs.nixlore.dev>
In-Reply-To: <46738.rc224966511@nixpkgs.nixlore.dev>
References: <46738@nixpkgs.nixlore.dev> <46738.rc224966511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46738#discussion_r224967108
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vulkan-loader/default.nix b/pkgs/development/libraries/vulkan-loader/default.nix
> @@ -1,6 +1,6 @@
>  { stdenv, fetchFromGitHub, cmake, python3, vulkan-headers, pkgconfig,
>    xlibsWrapper, libxcb, libXrandr, libXext, wayland, libGL_driver }:
> -let version = "1.1.82.0"; in
> +let version = "1.1.85"; in

Branches are mutable, so you should replace the `rev = ...` line with a reference to the specific git commit currently at the head of the branch, at least.
