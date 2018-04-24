From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Allow git to be cross-compiled
Date: Tue, 24 Apr 2018 19:24:13 +0000
Message-ID: <39425.rc183851358@nixpkgs.nixlore.dev>
In-Reply-To: <39425.patch.d111a42772bc@nixpkgs.nixlore.dev>
References: <39425@nixpkgs.nixlore.dev> <39425.patch.d111a42772bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39425#discussion_r183851358
X-GitHub-Login: bjornfor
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

Aren't these autoconf settings supposed to be dependent on the libc, not on build != host? (This may be a more general issue, just wondering.)
