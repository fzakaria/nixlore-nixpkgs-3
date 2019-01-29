From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: fix java toolchain regression
Date: Tue, 29 Jan 2019 10:36:29 +0000
Message-ID: <54780.rc251776947@nixpkgs.nixlore.dev>
In-Reply-To: <54780.rc251373919@nixpkgs.nixlore.dev>
References: <54780@nixpkgs.nixlore.dev> <54780.rc251373919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54780#discussion_r251776947
X-GitHub-Login: Profpatsch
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

Hm, which flags would be interesting except for `--java_toolchain`?
The user codebases I know of are mostly rather large company repositories, with custom toolchains and everything.
