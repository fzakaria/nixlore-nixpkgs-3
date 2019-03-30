From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: 0.22.0 -> 0.24.0
Date: Sat, 30 Mar 2019 15:39:57 +0000
Message-ID: <58147.rc270630582@nixpkgs.nixlore.dev>
In-Reply-To: <58147.patch.d019fd8c8ab0@nixpkgs.nixlore.dev>
References: <58147@nixpkgs.nixlore.dev> <58147.patch.d019fd8c8ab0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58147#discussion_r270630582
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/default.nix b/pkgs/development/tools/build-managers/bazel/default.nix
> @@ -236,34 +254,44 @@ stdenv.mkDerivation rec {
> [...]
> -    ./compile.sh
> -    scripts/generate_bash_completion.sh \
> -        --bazel=./output/bazel \
> -        --output=output/bazel-complete.bash \
> -        --prepend=scripts/bazel-complete-header.bash \
> -        --prepend=scripts/bazel-complete-template.bash
> +    # TODO Remove. Only in place for debugging Darwin Hydra issue.
> +    set -o xtrace

Note this should be removed before merging.
