From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] xcbuild: add wrapper
Date: Sat, 05 Nov 2016 07:15:21 +0000
Message-ID: <16540.rc86659767@nixpkgs.nixlore.dev>
In-Reply-To: <16540.patch.fc1f6f55ea6c@nixpkgs.nixlore.dev>
References: <16540@nixpkgs.nixlore.dev> <16540.patch.fc1f6f55ea6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16540#discussion_r86659767
X-GitHub-Login: matthewbauer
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

@grp Is this okay to do? I can't tell if these are actually okay to use for building things or if they are just for xcbuild testing.
