From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uefitool: init at 0.25.1
Date: Thu, 01 Nov 2018 13:23:43 +0000
Message-ID: <45963.rc230040186@nixpkgs.nixlore.dev>
In-Reply-To: <45963.rc224964144@nixpkgs.nixlore.dev>
References: <45963@nixpkgs.nixlore.dev> <45963.rc224964144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45963#discussion_r230040186
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/uefitool/default.nix b/pkgs/applications/misc/uefitool/default.nix
> @@ -0,0 +1,47 @@
> +{ stdenv, fetchurl, qmake, zip }:
> +
> +stdenv.mkDerivation rec {
> +  name = "UEFITool-${version}";
> +  version = "0.25.1";
> +
> +  src = fetchurl {

In exchange it adds an unneeded dependency to `zip`… right?

Regardless, I think this should be `fetchFromGitHub` :)
