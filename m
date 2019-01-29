From: "robinp" <robinp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: fix java toolchain regression
Date: Tue, 29 Jan 2019 13:03:54 +0000
Message-ID: <54780.rc251822594@nixpkgs.nixlore.dev>
In-Reply-To: <54780.rc251373919@nixpkgs.nixlore.dev>
References: <54780@nixpkgs.nixlore.dev> <54780.rc251373919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54780#discussion_r251822594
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

Sorry, I had in my mind all the other non-Java flags as well, like gcc and linker flags. But that's a separate issue.
