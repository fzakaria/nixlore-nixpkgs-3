From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildBazelPackage: autodetect nix toolchain instead of Xcode on Darwin
Date: Thu, 25 Jul 2019 10:04:24 +0000
Message-ID: <65308.rc307216958@nixpkgs.nixlore.dev>
In-Reply-To: <65308.rc307193287@nixpkgs.nixlore.dev>
References: <65308@nixpkgs.nixlore.dev> <65308.rc307193287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65308#discussion_r307216958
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

Sorry, I realized I'm still missing something while writing a comment. For example in https://github.com/NixOS/nixpkgs/pull/41914 you set such a variable. If I reason correctly it means that our cc-wrapper works the same for Darwin and can interpret these variables. The code in this PR explicitly converts Nix envvars into additional flags for Bazel. This should only be needed if Nix envvars do not work for Darwin at all, because otherwise they would be passed thanks to Nix hacks.

What am I missing here? Sorry, I don't know anything about Darwin so please bear with me.
