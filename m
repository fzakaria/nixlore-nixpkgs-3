From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Allow git to be cross-compiled
Date: Tue, 24 Apr 2018 20:06:01 +0000
Message-ID: <39425.rc183862768@nixpkgs.nixlore.dev>
In-Reply-To: <39425.rc183851358@nixpkgs.nixlore.dev>
References: <39425@nixpkgs.nixlore.dev> <39425.rc183851358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39425#discussion_r183862768
X-GitHub-Login: bgamari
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

Indeed these won't always be correct; we are trying to predict what the results would be if the autoconf tests were run on the host. Of course, this is a losing battle so the best we can do is guess. I believe these results should hold for most "reasonable" environments but if you know of any notable cases where these answers would be wrong then do let me know.
