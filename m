From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] squashfuse : unstable-2018-02-20 -> 0.1.103
Date: Sat, 04 Aug 2018 14:09:23 +0000
Message-ID: <44450.rc207709489@nixpkgs.nixlore.dev>
In-Reply-To: <44450.patch.3f0decd822ea@nixpkgs.nixlore.dev>
References: <44450@nixpkgs.nixlore.dev> <44450.patch.3f0decd822ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44450#discussion_r207709489
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/squashfuse/default.nix b/pkgs/tools/filesystems/squashfuse/default.nix
> @@ -21,11 +21,9 @@ stdenv.mkDerivation rec {
> [...]
> -  src = fetchFromGitHub {
> -    owner = "vasi";
> -    repo  = "${pname}";
> -    rev = "3f4a93f373796e88f7eee3a0c005ef60cb395d30";
> -    sha256 = "07jv4qjjz9ky3mw3p5prgs19g1bna9dcd7jjdz8083s1wyipdgcq";
> +  src = fetchurl {
> +    url = "https://github.com/vasi/squashfuse/archive/${version}.tar.gz";
> +    sha256 = "1pfh46b6r2pd0i12sgf6w9hb0n3wcx3m2a9clfar33sx8gz319dv";

No need to switch to fetchurl, use fetchFromGitHub
