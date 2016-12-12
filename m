From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mendeley: 1.16.3 -> 1.17.7 - WIP
Date: Mon, 12 Dec 2016 19:56:33 +0000
Message-ID: <21093.rc92026793@nixpkgs.nixlore.dev>
In-Reply-To: <21093.patch.c23d7dda4732@nixpkgs.nixlore.dev>
References: <21093@nixpkgs.nixlore.dev> <21093.patch.c23d7dda4732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21093#discussion_r92026793
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/mendeley/default.nix b/pkgs/applications/office/mendeley/default.nix
> @@ -51,7 +72,11 @@ stdenv.mkDerivation {
>      patchelf --set-interpreter $interpreter $out/bin/mendeleydesktop
>  
>      librarypath="${stdenv.lib.makeLibraryPath deps}:$out/lib:$out/lib/qt"

This still points to the vendor's Qt libraries.
