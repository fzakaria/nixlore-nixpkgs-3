From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logcheck: 1.3.17 -> 1.3.18
Date: Thu, 02 Mar 2017 21:20:04 +0000
Message-ID: <23317.rc104032555@nixpkgs.nixlore.dev>
In-Reply-To: <23317.rc103929210@nixpkgs.nixlore.dev>
References: <23317@nixpkgs.nixlore.dev> <23317.rc103929210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23317#discussion_r104032555
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/logcheck/default.nix b/pkgs/tools/system/logcheck/default.nix
> @@ -1,13 +1,12 @@
>  { stdenv, fetchurl, lockfileProgs, perl, mimeConstruct }:
>  
>  stdenv.mkDerivation rec {
> -  _name   = "logcheck";
> -  version = "1.3.17";
> -  name    = "${_name}-${version}";
> +  version = "1.3.18";
> +  name    = "logcheck_${version}";

The hyphen is needed for Nix to know what part of "name" is the package name and what is the version number.
