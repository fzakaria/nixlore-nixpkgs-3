From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] buildBazelPackage: poison all the fixed output derivations
Date: Mon, 02 Mar 2020 22:12:04 +0000
Message-ID: <80953.rc386682252@nixpkgs.nixlore.dev>
In-Reply-To: <80953.patch.fa6c5c3dc76a@nixpkgs.nixlore.dev>
References: <80953@nixpkgs.nixlore.dev> <80953.patch.fa6c5c3dc76a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80953#discussion_r386682252
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-bazel-package/default.nix b/pkgs/build-support/build-bazel-package/default.nix
> @@ -143,6 +145,14 @@ in stdenv.mkDerivation (fBuildAttrs // {
> 
>    preConfigure = ''
>      mkdir -p "$bazelOut"
> +
> +    test "${bazel.name}" = "$(<$deps/.nix-bazel-version)" || {
> +      echo "fixed output derivation was built for a different version version" >&2

```suggestion
      echo "fixed output derivation was built for a different bazel version" >&2
```
