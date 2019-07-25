From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildBazelPackage: autodetect nix toolchain instead of Xcode on Darwin
Date: Thu, 25 Jul 2019 09:35:01 +0000
Message-ID: <65308.rc307204215@nixpkgs.nixlore.dev>
In-Reply-To: <65308.rc307193287@nixpkgs.nixlore.dev>
References: <65308@nixpkgs.nixlore.dev> <65308.rc307193287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65308#discussion_r307204215
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-bazel-package/default.nix b/pkgs/build-support/build-bazel-package/default.nix
> @@ -109,13 +113,44 @@ in stdenv.mkDerivation (fBuildAttrs // {
>    buildPhase = fBuildAttrs.buildPhase or ''
>      runHook preBuild
>  
> +    '' + lib.optionalString stdenv.isDarwin ''
> +    # Bazel sandboxes the execution of the tools it invokes, so even though we are

Darwin packages don't always take advantage of the nix environment variables, see  https://github.com/NixOS/nixpkgs/pull/41914 for example.
