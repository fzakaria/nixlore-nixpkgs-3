From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add bazel 1 for backwards compatibility
Date: Wed, 26 Feb 2020 10:34:20 +0000
Message-ID: <81033.rc384406601@nixpkgs.nixlore.dev>
In-Reply-To: <81033.rc384402909@nixpkgs.nixlore.dev>
References: <81033@nixpkgs.nixlore.dev> <81033.rc384402909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81033#discussion_r384406601
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/common.nix b/pkgs/development/tools/build-managers/bazel/common.nix
> @@ -0,0 +1,563 @@
> [...]
> +  inherit src;
> +  sourceRoot = ".";
> +
> +  patches = [
> +    # On Darwin, the last argument to gcc is coming up as an empty string. i.e: ''
> +    # This is breaking the build of any C target. This patch removes the last
> +    # argument if it's found to be an empty string.
> +    (stdenv.lib.optional (toString javac11 == "v6.1") ./glibc2_3.patch)

It might also be a good idea to have `patches` as attribute to this common expression. I could think of older versions of Bazel (e.g. 0.26) where this might not apply and maybe the actual denominator here is the bazel version and not the javac11 version string?
