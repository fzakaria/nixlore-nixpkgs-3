From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: fix darwin build on hydra
Date: Fri, 13 Jul 2018 16:54:20 +0000
Message-ID: <42832.rc202412227@nixpkgs.nixlore.dev>
In-Reply-To: <42832.patch.cd3723bd045d@nixpkgs.nixlore.dev>
References: <42832@nixpkgs.nixlore.dev> <42832.patch.cd3723bd045d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42832#discussion_r202412227
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/default.nix b/pkgs/development/tools/build-managers/bazel/default.nix
> @@ -56,9 +56,396 @@ stdenv.mkDerivation rec {
> [...]
> +
> +    filegroup(
> +      name = "osx_wrapper",
> +      srcs = ["osx_cc_wrapper.sh"],
> +    )
> +  '';
> +
> +  crosstoolFile = writeText "CROSSTOOL" (''

This should use nix’ importing capabilities, since it’s a quite long file.
It consists mostly of “magic”, which is copied mostly verbatim as snippets from [here](https://github.com/bazelbuild/bazel/blob/0.13.0/tools/cpp/CROSSTOOL) as far as I can see.

It is also not clear at all from the nix file where the source comes from or what it does. Such a giant unknown code snippet should be documented extraordinarily well, and directly in the code (in order to not be “magic” to everybody but the commiter.)
