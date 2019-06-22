From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bazel: 0.26.1 -> 0.27.0
Date: Sat, 22 Jun 2019 19:37:24 +0000
Message-ID: <63532.rc296455312@nixpkgs.nixlore.dev>
In-Reply-To: <63532.rc295776064@nixpkgs.nixlore.dev>
References: <63532@nixpkgs.nixlore.dev> <63532.rc295776064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63532#discussion_r296455312
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/default.nix b/pkgs/development/tools/build-managers/bazel/default.nix
> @@ -375,6 +420,11 @@ stdenv.mkDerivation rec {
>  
>      wrapProgram "$out/bin/bazel" --add-flags --server_javabase="${runJdk}"
>  
> +    # generates the system bazelrc
> +    # warning: the name of the repository depends on the system, hence
> +    # the reference to .name
> +    echo "build --override_repository=${remote_java_tools.name}=${remote_java_tools}" > $out/bazelrc

I suggest moving the `bazelrc` into `$out/etc` or `$out/share`. It feels a bit odd to have it at the top-level of `$out`.

Also, aren't you missing `test` and `run`?
