From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] realsense + examples + udev rules
Date: Fri, 11 Sep 2020 09:21:01 +0000
Message-ID: <87503.rc486899656@nixpkgs.nixlore.dev>
In-Reply-To: <87503.patch.8ae6d91e17a0@nixpkgs.nixlore.dev>
References: <87503@nixpkgs.nixlore.dev> <87503.patch.8ae6d91e17a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87503#discussion_r486899656
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/librealsense/default.nix b/pkgs/development/libraries/librealsense/default.nix
> @@ -1,4 +1,19 @@
> [...]
> +{ stdenv, fetchFromGitHub, cmake, libusb1, ninja, pkgconfig, pkgs,
> +
> +  # The examples for instance contain realsense-viewer.
> +  buildExamples ? false, xorg, glfw3, libGLU
> +}:
> +
> +# See ./nixos/modules/hardware/intel-realsense.nix's option to also get udev rules
> +# TODO: turn buildExamples into multi output derivation

I'd advise to do this before we'd continue the review.
