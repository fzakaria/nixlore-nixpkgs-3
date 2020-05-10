From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_build-bazel-package:_switch_hash_mode_to_?= =?utf-8?q?=E2=80=9Cflat=E2=80=9D?=
Date: Sun, 10 May 2020 17:08:43 +0000
Message-ID: <87314.rc422672172@nixpkgs.nixlore.dev>
In-Reply-To: <87314.patch.1e19cc37bd7b@nixpkgs.nixlore.dev>
References: <87314@nixpkgs.nixlore.dev> <87314.patch.1e19cc37bd7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87314#discussion_r422672172
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-bazel-package/default.nix b/pkgs/build-support/build-bazel-package/default.nix
> @@ -146,14 +147,15 @@ in stdenv.mkDerivation (fBuildAttrs // {
>    preConfigure = ''
>      mkdir -p "$bazelOut"
> 
> -    test "${bazel.name}" = "$(<$deps/.nix-bazel-version)" || {
> +    (cd $bazelOut && tar xfz $deps)

> Note you'll have to manually trigger the builds for the derivations that use buildBazelPackage to make sure they all build correctly.

Unlike normal FOD staleness scenarios, this one happens to be safe, because if you forget to change the FOD and end up with a stale hash, this line will fail in the builder, since your input will be a directory that can't be extracted with `tar`.
