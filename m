From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: 0.18.0 -> 0.20.0
Date: Mon, 10 Dec 2018 10:14:50 +0000
Message-ID: <51748.rc240151558@nixpkgs.nixlore.dev>
In-Reply-To: <51748.patch.85148f6608d0@nixpkgs.nixlore.dev>
References: <51748@nixpkgs.nixlore.dev> <51748.patch.85148f6608d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51748#discussion_r240151558
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/default.nix b/pkgs/development/tools/build-managers/bazel/default.nix
> @@ -186,6 +186,10 @@ stdenv.mkDerivation rec {
>    checkPhase = ''
>      export TEST_TMPDIR=$(pwd)
>      ./output/bazel test --test_output=errors \
> +        --host_javabase=@bazel_tools//tools/jdk:absolute_javabase \
> +        --define=ABSOLUTE_JAVABASE=$JAVA_HOME \
> +        --host_java_toolchain=@bazel_tools//tools/jdk:toolchain_vanilla \
> +        --java_toolchain=@bazel_tools//tools/jdk:toolchain_vanilla \

What do these lines do? It looks similar to what https://github.com/NixOS/nixpkgs/pull/51783/files#diff-4746b81564a01e241a84d455575437e7R191 does in one line.
