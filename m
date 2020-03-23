From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcstar: init at 1.7.2 + perl package dependencies
Date: Mon, 23 Mar 2020 19:49:53 +0000
Message-ID: <83021.rc396716416@nixpkgs.nixlore.dev>
In-Reply-To: <83021.patch.e672a6511276@nixpkgs.nixlore.dev>
References: <83021@nixpkgs.nixlore.dev> <83021.patch.e672a6511276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83021#discussion_r396716416
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gcstar/default.nix b/pkgs/applications/misc/gcstar/default.nix
> @@ -0,0 +1,82 @@
> +{stdenv, fetchurl, bash, perl, gtk2, perlPackages, wrapGAppsHook}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "gcstar";
> +  version = "1.7.2";
> +
> +  src = fetchurl {

any specific reason to not use `fetchFromGitHub` ?
