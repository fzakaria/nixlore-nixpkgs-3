From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bazel: fix strict action env
Date: Tue, 03 Dec 2019 23:16:24 +0000
Message-ID: <73309.rc353473905@nixpkgs.nixlore.dev>
In-Reply-To: <73309.rc353473516@nixpkgs.nixlore.dev>
References: <73309@nixpkgs.nixlore.dev> <73309.rc353473516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73309#discussion_r353473905
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/default.nix b/pkgs/development/tools/build-managers/bazel/default.nix
> @@ -479,6 +484,10 @@ stdenv.mkDerivation rec {
>      echo "build --override_repository=${remote_java_tools.name}=${remote_java_tools}" > $out/etc/bazelrc
>      echo "build --distdir=${distDir}" >> $out/etc/bazelrc
>  
> +    # we set a custom bazelrc in $out/etc/bazelrc
> +    # the following "try-import" restores the read of the system-wide bazel.bazelrc
> +    echo "try-import /etc/bazel.bazelrc" >> $out/etc/bazelrc

Well, plus that part:
```
      build --distdir=${distDir}
      fetch --distdir=${distDir}
      build --copt="$(echo $NIX_CFLAGS_COMPILE | sed -e 's/ /" --copt="/g')"
      build --host_copt="$(echo $NIX_CFLAGS_COMPILE | sed -e 's/ /" --host_copt="/g')"
      build --linkopt="-Wl,$(echo $NIX_LDFLAGS | sed -e 's/ /" --linkopt="-Wl,/g')"
      build --host_linkopt="-Wl,$(echo $NIX_LDFLAGS | sed -e 's/ /" --host_linkopt="-Wl,/g')"
      build --host_javabase='@local_jdk//:jdk'   
      build --host_java_toolchain='${javaToolchain}'
```

and dropping the
```
      # bazel reads its system bazelrc in /etc
      # override this path to a builtin one
      substituteInPlace \
        src/main/cpp/option_processor.cc \
        --replace BAZEL_SYSTEM_BAZELRC_PATH "\"$out/etc/bazelrc\""
```
