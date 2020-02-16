From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moolticute: 0.30.8 -> 0.42.32-testing
Date: Sun, 16 Feb 2020 08:35:21 +0000
Message-ID: <80222.rc379885244@nixpkgs.nixlore.dev>
In-Reply-To: <80222.rc379885029@nixpkgs.nixlore.dev>
References: <80222@nixpkgs.nixlore.dev> <80222.rc379885029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80222#discussion_r379885244
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/moolticute/default.nix b/pkgs/applications/misc/moolticute/default.nix
> @@ -1,36 +1,44 @@
> [...]
> +, qmake
> +, qtbase
> +, qttools
> +, qtwebsockets
>  }:
>  
> -stdenv.mkDerivation rec {
> +mkDerivation rec {

for qt packages, yes. This mkDerivation is actually different than stdenv.mkDerivation.
