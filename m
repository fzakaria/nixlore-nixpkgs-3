From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildBazelPackage: autodetect nix toolchain instead of Xcode on Darwin
Date: Thu, 25 Jul 2019 09:12:04 +0000
Message-ID: <65308.rc307193287@nixpkgs.nixlore.dev>
In-Reply-To: <65308.patch.e5064e54fb9c@nixpkgs.nixlore.dev>
References: <65308@nixpkgs.nixlore.dev> <65308.patch.e5064e54fb9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65308#discussion_r307193287
X-GitHub-Login: abbradar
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

This comment is not accurate because Bazel for `buildBazelPackage` is built with Nix hacks. Sorry, I didn't fully get why doesn't this work on Darwin - can you re-explain so that we can put this in a comment?
