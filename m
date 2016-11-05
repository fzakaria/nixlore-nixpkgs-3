From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] xcbuild: add wrapper
Date: Sat, 05 Nov 2016 07:12:22 +0000
Message-ID: <16540.rc86659738@nixpkgs.nixlore.dev>
In-Reply-To: <16540.rc86659094@nixpkgs.nixlore.dev>
References: <16540@nixpkgs.nixlore.dev> <16540.rc86659094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16540#discussion_r86659738
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/xcbuild/developer.nix b/pkgs/development/tools/xcbuild/developer.nix
> @@ -0,0 +1,142 @@
> [...]
> +  name = "Xcode.app";
> +  buildInputs = [ xcbuild ];
> +  buildCommand = ''
> +    mkdir -p $out/Contents/Developer/Library/Xcode/Specifications/
> +    cp ${xcbuild}/Library/Xcode/Specifications/* $out/Contents/Developer/Library/Xcode/Specifications/
> +
> +    /usr/bin/plutil -convert xml1 ${writeText "Lex.xcspec" (builtins.toJSON Lex)} -o $out/Contents/Developer/Library/Xcode/Specifications/Lex.xcspec
> +    /usr/bin/plutil -convert xml1 ${writeText "Yacc.xcspec" (builtins.toJSON Yacc)} -o $out/Contents/Developer/Library/Xcode/Specifications/Yacc.xcspec

So, should something like this work? When I try it with Apple's plutil it converts the json format to the xml format. With xcbuild's plutil, it says something about "format not detected". Is there some way to get a "json -> xml" conversion working?
