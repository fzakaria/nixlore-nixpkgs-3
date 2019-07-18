From: "matthias-t" <matthias-t@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] redshift-wlroots: init at 1.12
Date: Thu, 18 Jul 2019 07:54:36 +0000
Message-ID: <63926.rc304780242@nixpkgs.nixlore.dev>
In-Reply-To: <63926.rc298808516@nixpkgs.nixlore.dev>
References: <63926@nixpkgs.nixlore.dev> <63926.rc298808516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63926#discussion_r304780242
X-GitHub-Login: matthias-t
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/redshift/default.nix b/pkgs/applications/misc/redshift/default.nix
> @@ -9,18 +9,25 @@
> [...]
>  
>  stdenv.mkDerivation rec {
> -  name = "redshift-${version}";
> +  name = "redshift${stdenv.lib.optionalString wlrootsSupport "-wlroots"}-${version}";
>    version = "1.12";
>  
> -  src = fetchFromGitHub {
> +  src = fetchFromGitHub (if wlrootsSupport then {

@JohnAZoidberg here you go, anyway
