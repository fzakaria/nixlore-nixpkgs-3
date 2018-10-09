From: "aij" <aij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opensm: 3.3.20 -> 3.3.21
Date: Tue, 09 Oct 2018 13:22:26 +0000
Message-ID: <47732.rc223697428@nixpkgs.nixlore.dev>
In-Reply-To: <47732.rc223468109@nixpkgs.nixlore.dev>
References: <47732@nixpkgs.nixlore.dev> <47732.rc223468109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47732#discussion_r223697428
X-GitHub-Login: aij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/opensm/default.nix b/pkgs/tools/networking/opensm/default.nix
> @@ -16,6 +17,8 @@ stdenv.mkDerivation rec {
>  
>    preConfigure = "bash ./autogen.sh";

Won't `patchShebangs` patch it to use bash from the *target* env instead of the build/native env? 

I would expect the `bash` on the path during the build (preConfigure) to be the one from the build env. Is it not?
