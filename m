From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Allow git to be cross-compiled
Date: Tue, 24 Apr 2018 20:07:57 +0000
Message-ID: <39425.rc183863288@nixpkgs.nixlore.dev>
In-Reply-To: <39425.rc183851358@nixpkgs.nixlore.dev>
References: <39425@nixpkgs.nixlore.dev> <39425.rc183851358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39425#discussion_r183863288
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

I should say that I also find this sort of hack quite unsatisfactory. I've needed to do this quite a bit while getting things cross-compiling but sadly haven't yet come up with a better option.
