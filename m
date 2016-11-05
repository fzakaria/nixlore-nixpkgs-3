From: "grp" <grp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] xcbuild: add wrapper
Date: Sat, 05 Nov 2016 07:22:52 +0000
Message-ID: <16540.rc86659847@nixpkgs.nixlore.dev>
In-Reply-To: <16540.rc86659767@nixpkgs.nixlore.dev>
References: <16540@nixpkgs.nixlore.dev> <16540.rc86659767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16540#discussion_r86659847
X-GitHub-Login: grp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/xcbuild/developer.nix b/pkgs/development/tools/xcbuild/developer.nix
> @@ -0,0 +1,142 @@
> [...]
> +in
> +
> +stdenv.mkDerivation {
> +  name = "Xcode.app";
> +  buildInputs = [ xcbuild ];
> +  buildCommand = ''
> +    mkdir -p $out/Contents/Developer/Library/Xcode/Specifications/
> +    cp ${xcbuild}/Library/Xcode/Specifications/* $out/Contents/Developer/Library/Xcode/Specifications/

They aren't super well tested yet since the set isn't complete, but the hope is that they'd be for exactly this. (If you use xcbuild's CMake install, it can setup the directory structure for you, but not sure if that's common to use with Nix.)
