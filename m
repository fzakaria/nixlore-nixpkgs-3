From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] musl-cross, native-musl, cross fixes, oh my!
Date: Tue, 06 Feb 2018 13:39:44 +0000
Message-ID: <34645.rc166300737@nixpkgs.nixlore.dev>
In-Reply-To: <34645.rc166192041@nixpkgs.nixlore.dev>
References: <34645@nixpkgs.nixlore.dev> <34645.rc166192041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34645#discussion_r166300737
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/libcap/default.nix b/pkgs/os-specific/linux/libcap/default.nix
> @@ -22,6 +22,8 @@ stdenv.mkDerivation rec {
>    makeFlags = [
>      "lib=lib"
>      (stdenv.lib.optional (pam != null) "PAM_CAP=yes")
> +    "BUILD_CC=${buildPackages.stdenv.cc.targetPrefix}gcc"

Done, also noticed this should be using depsBuildBuild and other minor cleanups.
