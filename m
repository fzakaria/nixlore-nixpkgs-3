From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opensm: 3.3.20 -> 3.3.21
Date: Tue, 09 Oct 2018 16:40:00 +0000
Message-ID: <47732.rc223777245@nixpkgs.nixlore.dev>
In-Reply-To: <47732.rc223468109@nixpkgs.nixlore.dev>
References: <47732@nixpkgs.nixlore.dev> <47732.rc223468109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47732#discussion_r223777245
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/opensm/default.nix b/pkgs/tools/networking/opensm/default.nix
> @@ -16,6 +17,8 @@ stdenv.mkDerivation rec {
>  
>    preConfigure = "bash ./autogen.sh";

@c0bw3b I am still curious what would actually happen in a cross environment. `nativeBuildInputs` and `buildInputs` determine what should be run time and what should be pure build time dependency. These parts should be clear then. However, `bash` is part of the build env, such that the `fixupPhase` would write a `bash` into scripts that belongs to the build env instead the target env? 
I am sure nix has some magic going on that fixes it correctly but it is not obvious to me.
