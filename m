From: "robinp" <robinp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: fix java toolchain regression
Date: Mon, 28 Jan 2019 11:19:33 +0000
Message-ID: <54780.rc251373919@nixpkgs.nixlore.dev>
In-Reply-To: <54780.patch.214e08b7e460@nixpkgs.nixlore.dev>
References: <54780@nixpkgs.nixlore.dev> <54780.patch.214e08b7e460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54780#discussion_r251373919
X-GitHub-Login: robinp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/default.nix b/pkgs/development/tools/build-managers/bazel/default.nix
> @@ -268,7 +269,9 @@ stdenv.mkDerivation rec {
>      export TEST_TMPDIR=$(pwd)
>  
>      hello_test () {
> -      $out/bin/bazel test --test_output=errors \
> +      $out/bin/bazel test \
> +        --test_output=errors \
> +        --java_toolchain='${javaToolchain}' \

Somewhat orthogonal question: should this nix derivation provide among its outputs a `.bazelrc` file ready to import into the user's own `.bazelrc`, setting up all these flags? They are needed anyway for compilations to succeed in a nix env.
