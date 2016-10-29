From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] vulkan / amdgpu-pro update
Date: Sat, 29 Oct 2016 11:51:57 +0000
Message-ID: <19936.rc85639065@nixpkgs.nixlore.dev>
In-Reply-To: <19936.rc85451906@nixpkgs.nixlore.dev>
References: <19936@nixpkgs.nixlore.dev> <19936.rc85451906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19936#discussion_r85639065
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vulkan-loader/default.nix b/pkgs/development/libraries/vulkan-loader/default.nix
> @@ -1,8 +1,6 @@
>  { stdenv, fetchgit, fetchFromGitHub, cmake, pkgconfig, git, python3,
>    python3Packages, glslang, spirv-tools, x11, libxcb, wayland }:
>  
> -assert stdenv.system == "x86_64-linux";

`meta.platforms` list is probably the best place. Only three system values are commonly used, I think, so the rest seems not too much significant anyway.
