From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nheko: 0.6.4 -> 0.7.1
Date: Thu, 30 Apr 2020 01:26:39 +0000
Message-ID: <85922.rc417704650@nixpkgs.nixlore.dev>
In-Reply-To: <85922.patch.bdcbfc77c9bd@nixpkgs.nixlore.dev>
References: <85922@nixpkgs.nixlore.dev> <85922.patch.bdcbfc77c9bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85922#discussion_r417704650
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mtxclient/default.nix b/pkgs/development/libraries/mtxclient/default.nix
> @@ -18,8 +30,18 @@ stdenv.mkDerivation rec {
> [...]
> -  nativeBuildInputs = [ cmake pkgconfig ];
> -  buildInputs = [ boost openssl zlib libsodium olm ];
> +  nativeBuildInputs = [
> +    cmake
> +    pkgconfig
> +  ];
> +  buildInputs = [
> +    spdlog

Commit message says "mtxclient: format inputs and arguments", but you add `spdlog`.
