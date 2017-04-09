From: "ndowens" <ndowens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tig: 2.2 -> 2.2.1
Date: Sun, 09 Apr 2017 17:14:24 +0000
Message-ID: <24770.rc110547567@nixpkgs.nixlore.dev>
In-Reply-To: <24770.patch.8043e416e638@nixpkgs.nixlore.dev>
References: <24770@nixpkgs.nixlore.dev> <24770.patch.8043e416e638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24770#discussion_r110547567
X-GitHub-Login: ndowens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/tig/default.nix b/pkgs/applications/version-management/git-and-tools/tig/default.nix
> @@ -3,11 +3,11 @@
>  }:
>  
>  stdenv.mkDerivation rec {
> -  name = "tig-2.2";
> +  name = "tig-2.2.1";
>  
>    src = fetchurl {
> -    url = "http://jonas.nitro.dk/tig/releases/${name}.tar.gz";

Have you tried fetchFromGitHub, as it is now the preferred method when possible. When you do it, rev is most likely gonna be:
rev = "v${version}"; sometimes it is rev = version; according how the upstream lists their version
