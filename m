From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] [wip] Statically built Nix
Date: Mon, 25 Feb 2019 19:11:43 +0000
Message-ID: <56281.rc259975255@nixpkgs.nixlore.dev>
In-Reply-To: <56281@nixpkgs.nixlore.dev>
References: <56281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56281#discussion_r259975255
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/aws-c-common/default.nix b/pkgs/development/libraries/aws-c-common/default.nix
> @@ -13,6 +13,10 @@ stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [ cmake ];
>  
> +  postPatch = stdenv.lib.optionalString stdenv.hostPlatform.isMusl ''
> +    sed -i "24ireturn()" cmake/AwsTestHarness.cmake

This is fragile. In general, a better approach is to generate a patch with `diff -U1`.

This breaks non-musl configure with:
```
CMake Error at tests/CMakeLists.txt:260 (target_compile_options):
  Cannot specify compile options for target "aws-c-common-tests" which is not
  built by this project.
```
Why does it work with musl?

You could try `-DBUILD_TESTING=OFF` instead.
