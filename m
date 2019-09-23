From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] envoy: 1.3.0 -> 1.11.1
Date: Mon, 23 Sep 2019 13:39:46 +0000
Message-ID: <69279.rc327119439@nixpkgs.nixlore.dev>
In-Reply-To: <69279.rc327111156@nixpkgs.nixlore.dev>
References: <69279@nixpkgs.nixlore.dev> <69279.rc327111156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69279#discussion_r327119439
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-bazel-package/default.nix b/pkgs/build-support/build-bazel-package/default.nix
> @@ -145,6 +150,14 @@ in stdenv.mkDerivation (fBuildAttrs // {
> [...]
>      '' + ''
>  
> +    BAZEL_USE_CPP_ONLY_TOOLCHAIN=1 \
> +    USER=homeless-shelter \
> +    bazel \
> +      --output_base="$bazelOut" \
> +      --output_user_root="$bazelUserRoot" \
> +      sync \

It forces the evaluation of all external repositories, with the `--configure` flag it will only evaluate `local_*` repositories. This was necessary because some of the `local_*` repositories weren't being evaluated in the build derivation, I suspect because of some interaction with `rules_foreign_cc`.

https://blog.bazel.build/2018/07/09/bazel-sync-and-resolved-file.html
https://docs.bazel.build/versions/master/command-line-reference.html#sync

The `sync` command looks perfect for our use case, but it doesn't work in all repos: because it forces evaluation of all the external repos it can hit some evaluation paths that are not exercised in normal builds, so I think using `fetch` works better in general.
