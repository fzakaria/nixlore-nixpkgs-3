From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt59: darwin compatibility
Date: Mon, 13 Nov 2017 18:22:20 +0000
Message-ID: <31570.rc150622730@nixpkgs.nixlore.dev>
In-Reply-To: <31570.patch.f260946fb189@nixpkgs.nixlore.dev>
References: <31570@nixpkgs.nixlore.dev> <31570.patch.f260946fb189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31570#discussion_r150622730
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/modules/qtbase.nix b/pkgs/development/libraries/qt-5/modules/qtbase.nix
> @@ -135,10 +135,15 @@ stdenv.mkDerivation {
> [...]
> +      substituteInPlace ./mkspecs/common/mac.conf \
> +        --replace "/System/Library/Frameworks/OpenGL.framework/" "${darwin.apple_sdk.frameworks.OpenGL}/Library/Frameworks/OpenGL.framework/"
> +      substituteInPlace ./mkspecs/common/mac.conf \
> +        --replace "/System/Library/Frameworks/AGL.framework/" "${darwin.apple_sdk.frameworks.AGL}/Library/Frameworks/AGL.framework/"
> +
> +      # Recent Qt releases use SDK (and Objective-C) features beyond
> +      # the 10.10 available in nixpkgs
> +      sed 's/NSEnumerator<NSWindow\*>/NSEnumerator/' -i ./src/plugins/platforms/cocoa/qcocoawindow.mm

I prefer using substituteInPlace for literals so you don't have to worry about escaping stuff.
