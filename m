From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Allow git to be cross-compiled
Date: Tue, 24 Apr 2018 20:06:56 +0000
Message-ID: <39425.rc183863007@nixpkgs.nixlore.dev>
In-Reply-To: <39425.rc183851358@nixpkgs.nixlore.dev>
References: <39425@nixpkgs.nixlore.dev> <39425.rc183851358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39425#discussion_r183863007
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git/default.nix b/pkgs/applications/version-management/git-and-tools/git/default.nix
> @@ -62,6 +62,11 @@ stdenv.mkDerivation {
>    NIX_LDFLAGS = stdenv.lib.optionalString (!stdenv.cc.isClang) "-lgcc_s"
>                + stdenv.lib.optionalString (stdenv.isFreeBSD) "-lthr";
>  
> +  configureFlags = stdenv.lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
> +    "ac_cv_fread_reads_directories=yes"
> +    "ac_cv_snprintf_returns_bogus=no"

Improving that will not cause native rebuilds so easy to do later.
