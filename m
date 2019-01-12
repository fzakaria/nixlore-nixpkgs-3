From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel-remote: init at 2019-01-12
Date: Sat, 12 Jan 2019 12:34:40 +0000
Message-ID: <53840.rc247311813@nixpkgs.nixlore.dev>
In-Reply-To: <53840.patch.8b272f31a473@nixpkgs.nixlore.dev>
References: <53840@nixpkgs.nixlore.dev> <53840.patch.8b272f31a473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53840#discussion_r247311813
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-bazel-package/default.nix b/pkgs/build-support/build-bazel-package/default.nix
> @@ -46,6 +46,7 @@ in stdenv.mkDerivation (fBuildAttrs // {
>  
>        # Patching markers to make them deterministic
>        sed -i 's, -\?[0-9][0-9]*$, 1,' $bazelOut/external/\@*.marker
> +      sed -i '/^ENV:TMP.*/d' $bazelOut/external/\@*.marker

This can change the hash of the dependencies, I've tested `pythonPackages.tensorflow` and it still matches, but both `bazel-deps` and `bazel-watcher` don't build with the version of Bazel we have on master so I can't check.
