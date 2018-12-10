From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: 0.18.0 -> 0.20.0
Date: Mon, 10 Dec 2018 12:57:52 +0000
Message-ID: <51748.rc240199207@nixpkgs.nixlore.dev>
In-Reply-To: <51748.rc240151558@nixpkgs.nixlore.dev>
References: <51748@nixpkgs.nixlore.dev> <51748.rc240151558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51748#discussion_r240199207
X-GitHub-Login: uri-canva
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

`--server_javabase` set the java version used for the Bazel server, `--host_javabase` sets the java version used for the worker processes, `--*java_toolchain` sets the toolchain used to build java code.

I'm surprised setting `--server_javabase` is enough, maybe the other two default to the value passed for that.

Why I pass it separately here is that in the `checkPhase` we haven't wrapped the program yet (#51783 deletes `checkPhase` so it doesn't have that issue).
