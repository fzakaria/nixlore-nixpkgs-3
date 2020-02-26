From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add bazel 1 for backwards compatibility
Date: Wed, 26 Feb 2020 10:27:45 +0000
Message-ID: <81033.rc384402909@nixpkgs.nixlore.dev>
In-Reply-To: <81033.r364783573@nixpkgs.nixlore.dev>
References: <81033@nixpkgs.nixlore.dev> <81033.r364783573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81033#discussion_r384402909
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

This line seems out of place. The comment above corresponds to the patch one line below?
