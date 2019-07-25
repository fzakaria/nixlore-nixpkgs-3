From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildBazelPackage: autodetect nix toolchain instead of Xcode on Darwin
Date: Thu, 25 Jul 2019 12:19:55 +0000
Message-ID: <65308.rc307265686@nixpkgs.nixlore.dev>
In-Reply-To: <65308.rc307193287@nixpkgs.nixlore.dev>
References: <65308@nixpkgs.nixlore.dev> <65308.rc307193287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65308#discussion_r307265686
X-GitHub-Login: Profpatsch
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

Was the merge okay or should we revert?
