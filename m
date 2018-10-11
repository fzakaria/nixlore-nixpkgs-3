From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] treewide: Use fetchFromGitHub instead of fetchurl
Date: Thu, 11 Oct 2018 17:04:26 +0000
Message-ID: <48044.rc224528192@nixpkgs.nixlore.dev>
In-Reply-To: <48044.patch.027ee440b5b0@nixpkgs.nixlore.dev>
References: <48044@nixpkgs.nixlore.dev> <48044.patch.027ee440b5b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48044#discussion_r224528192
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/shadowsocks-libev/default.nix b/pkgs/tools/networking/shadowsocks-libev/default.nix
> @@ -8,11 +8,12 @@ stdenv.mkDerivation rec {
> [...]
>    # Git tag includes CMake build files which are much more convenient.
> -  # fetchgit because submodules.
> -  src = fetchgit {
> -    url = "https://github.com/shadowsocks/shadowsocks-libev";
> +  src = fetchFromGitHub {
> +    owner = "shadowsocks";
> +    repo = "shadowsocks-libev";
>      rev = "refs/tags/v${version}";

If you point at `v${version}` you get the archive tarball of the repository which contains the CMake build files too.
