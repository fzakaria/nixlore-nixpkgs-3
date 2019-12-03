From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bazel: fix strict action env
Date: Tue, 03 Dec 2019 23:15:05 +0000
Message-ID: <73309.rc353473516@nixpkgs.nixlore.dev>
In-Reply-To: <73309.patch.c0a6fc4a561e@nixpkgs.nixlore.dev>
References: <73309@nixpkgs.nixlore.dev> <73309.patch.c0a6fc4a561e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73309#discussion_r353473516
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

Maybe a stupid question, but can we stop using `$out/etc/bazelrc` entirely, and instead add `--override_repository=${remote_java_tools.name}=${remote_java_tools}"` and `--distdir=${distDir}` to the bazel wrapper already present at https://github.com/NixOS/nixpkgs/pull/73309/files#diff-4746b81564a01e241a84d455575437e7R478?
