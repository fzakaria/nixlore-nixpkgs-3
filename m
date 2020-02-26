From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add bazel 1 for backwards compatibility
Date: Wed, 26 Feb 2020 10:50:23 +0000
Message-ID: <81033.rc384415501@nixpkgs.nixlore.dev>
In-Reply-To: <81033.rc384402909@nixpkgs.nixlore.dev>
References: <81033@nixpkgs.nixlore.dev> <81033.rc384402909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81033#discussion_r384415501
X-GitHub-Login: mjlbach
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

Should I refactor all of the patches into the default.nix? It seems like most of the current patches are applicable across versions, but should that change some can be shifted back into default.nix. Fixed the patch location.
