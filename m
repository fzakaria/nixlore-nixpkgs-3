From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nim: 0.18.0 -> 0.19.0
Date: Tue, 30 Oct 2018 21:54:33 +0000
Message-ID: <49250.rc229500505@nixpkgs.nixlore.dev>
In-Reply-To: <49250.patch.9dcdf5a54564@nixpkgs.nixlore.dev>
References: <49250@nixpkgs.nixlore.dev> <49250.patch.9dcdf5a54564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49250#discussion_r229500505
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/nim/default.nix b/pkgs/development/compilers/nim/default.nix
> @@ -30,10 +29,16 @@ stdenv.mkDerivation rec {
>  
>    buildInputs = [
>      makeWrapper nodejs-slim-8_x tzdata coreutils

`makeWrapper tzdata coreutils` should be in `nativeBuildInputs` (they're needed only in installPhase and checkPhase)
