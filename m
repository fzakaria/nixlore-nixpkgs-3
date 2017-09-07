From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Slic3r: 1.2.9 -> 1.3.0-dev
Date: Thu, 07 Sep 2017 19:19:40 +0000
Message-ID: <28958.rc137632204@nixpkgs.nixlore.dev>
In-Reply-To: <28958.patch.55cf4394f6a3@nixpkgs.nixlore.dev>
References: <28958@nixpkgs.nixlore.dev> <28958.patch.55cf4394f6a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28958#discussion_r137632204
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/slic3r/default.nix b/pkgs/applications/misc/slic3r/default.nix
> @@ -1,22 +1,25 @@
>  { stdenv, fetchgit, perl, makeWrapper, makeDesktopItem
> -, which, perlPackages
> +, which, perlPackages, fetchFromGitHub, boost, linuxHeaders
>  }:
>  
>  stdenv.mkDerivation rec {
> -  version = "1.2.9";
> +  version = "1.3.0-dev";

IMHO nixpkgs should package the latest _releases_ from upstream. Version 1.3.0-dev is not a release.
