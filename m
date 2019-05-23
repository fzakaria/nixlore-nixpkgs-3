From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libglvnd, ocl-icd, vulkan-loader: Add /run/opengl-driver(-32) to RUNPATH.
Date: Thu, 23 May 2019 03:20:55 +0000
Message-ID: <60985.rc286762496@nixpkgs.nixlore.dev>
In-Reply-To: <60985.patch.2874e849d99e@nixpkgs.nixlore.dev>
References: <60985@nixpkgs.nixlore.dev> <60985.patch.2874e849d99e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60985#discussion_r286762496
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/add-opengl-runpath/setup-hook.sh b/pkgs/build-support/add-opengl-runpath/setup-hook.sh
> @@ -0,0 +1,28 @@
> +# Set RUNPATH so that driver libraries in /run/opengl-driver(-32)/lib can be found.
> +# This is needed to not rely on LD_LIBRARY_PATH which does not work with setuid
> +# executables. Fixes https://github.com/NixOS/nixpkgs/issues/22760. It must be run
> +# in postFixup because RUNPATH stripping in fixup would undo it. Note that patchelf
> +# actually sets RUNPATH not RPATH, which applies only to dependencies of the binary
> +# it set on (including for dlopen), so the RUNPATH must indeed be set on these
> +# libraries and would not work if set only on executables.
> +addOpenGLRunpath() {

This should be a no-op on macOS. We can link to the OpenGL framework there I think.
