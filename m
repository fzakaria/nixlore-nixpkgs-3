From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add more CMake flags
Date: Mon, 11 Mar 2019 11:43:27 +0000
Message-ID: <56391.rc264194582@nixpkgs.nixlore.dev>
In-Reply-To: <56391.patch.6ed49262f506@nixpkgs.nixlore.dev>
References: <56391@nixpkgs.nixlore.dev> <56391.patch.6ed49262f506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56391#discussion_r264194582
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/google-gflags/default.nix b/pkgs/development/libraries/google-gflags/default.nix
> @@ -17,8 +17,6 @@ stdenv.mkDerivation rec {
>    preConfigure = "rm BUILD";
>  
>    cmakeFlags = [
> -    "-DBUILD_SHARED_LIBS=ON"
> -    "-DBUILD_STATIC_LIBS=ON"

Building the static library in all cases is intentional (needed by some packages that do not expect shared gflags).
