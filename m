From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] xcbuild: add wrapper
Date: Thu, 10 Nov 2016 13:40:26 +0000
Message-ID: <16540.rc87395031@nixpkgs.nixlore.dev>
In-Reply-To: <16540.rc86659767@nixpkgs.nixlore.dev>
References: <16540@nixpkgs.nixlore.dev> <16540.rc86659767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16540#discussion_r87395031
X-GitHub-Login: copumpkin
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

@grp that `${xcbuild}` thing is our build of `xcbuild`, so the directory structure was already set up on it by your cmake scripts
