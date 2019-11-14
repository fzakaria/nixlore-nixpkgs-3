From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bazel: fix strict action env
Date: Thu, 14 Nov 2019 08:43:56 +0000
Message-ID: <73309.rc346183792@nixpkgs.nixlore.dev>
In-Reply-To: <73309.patch.c0a6fc4a561e@nixpkgs.nixlore.dev>
References: <73309@nixpkgs.nixlore.dev> <73309.patch.c0a6fc4a561e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73309#discussion_r346183792
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/default.nix b/pkgs/development/tools/build-managers/bazel/default.nix
> @@ -145,6 +146,10 @@ stdenv.mkDerivation rec {
>      # This is breaking the build of any C target. This patch removes the last
>      # argument if it's found to be an empty string.
>      ./trim-last-argument-to-gcc-if-empty.patch
> +
> +    # replace hard coded non hermetic paths by NIX_DEFAULT_BAZEL_SHELL_PATH
> +    # we are doing this with a patch to ensure we systematically catch changes in this line
> +    ./strict_action_env.patch

please call the placeholder `@strictActionEnvPath@` (or similar), and do a `substituteAll` on the patch file before applying it, instead of the substitution in `postPatch`. You might want to move the comment from down there to here:

```
      # --experimental_strict_action_env (which will soon become the
      # default, see bazelbuild/bazel#2574) hardcodes the default
      # action environment to a value that on NixOS at least is bogus.
      # So we hardcode it to something useful.
```
