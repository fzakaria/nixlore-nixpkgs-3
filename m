From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] redshift-wlroots: init at 1.12
Date: Sat, 29 Jun 2019 19:04:14 +0000
Message-ID: <63926.rc298808516@nixpkgs.nixlore.dev>
In-Reply-To: <63926.patch.81515be57edc@nixpkgs.nixlore.dev>
References: <63926@nixpkgs.nixlore.dev> <63926.patch.81515be57edc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63926#discussion_r298808516
X-GitHub-Login: JohnAZoidberg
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

It's just a single patch. If it applies to the lastest release of the proper redshift, I'd rather do that with `patches = [ fetchpatch { url = "https://github.com/minus7/redshift/commit/eecbfedac48f827e96ad5e151de8f41f6cd3af66.diff"; sha256 = ""; } ];` rather than substituting the entire soruce tree.
