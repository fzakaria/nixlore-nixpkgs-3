From: "grp" <grp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] xcbuild: add wrapper
Date: Thu, 10 Nov 2016 20:57:42 +0000
Message-ID: <16540.rc87483919@nixpkgs.nixlore.dev>
In-Reply-To: <16540.rc87395137@nixpkgs.nixlore.dev>
References: <16540@nixpkgs.nixlore.dev> <16540.rc87395137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16540#discussion_r87483919
X-GitHub-Login: grp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/xcbuild/default.nix b/pkgs/development/tools/xcbuild/default.nix
> @@ -39,5 +39,6 @@ in stdenv.mkDerivation rec {
>      rmdir $out/usr
>    '';
>  
> -  buildInputs = [ cmake zlib libxml2 libpng CoreServices CoreGraphics ImageIO ];
> -}
> \ No newline at end of file
> +  buildInputs = [ cmake zlib libxml2 libpng ninja ]
> +    ++ stdenv.lib.optionals stdenv.isDarwin [ CoreServices CoreGraphics ImageIO ];

I can explain that! Nothing in that command line says what target to build for, so it's defaulting to the host. And `-arch` is a Darwin-specific flag, and `__unused` is a Darwin extension, hence the errors.

The way xcbuild / Xcode says what platform to build for is through the `-m<platform>-version-min=` flag, which both sets the deployment target and the target triple (usually set by `-target <triple>`). Those are controlled by some options from the platform's `Info.plist`.

Here's what it should be to build for macOS:
```
DefaultProperties = {
    DEPLOYMENT_TARGET_SETTING_NAME = "MACOSX_DEPLOYMENT_TARGET";
    DEPLOYMENT_TARGET_CLANG_ENV_NAME = "MACOSX_DEPLOYMENT_TARGET";
    DEPLOYMENT_TARGET_CLANG_FLAG_NAME = "mmacosx-version-min";
};
```
Those end up being passed to clang like this (from `com.apple.compilers.llvm.clang.1_0.xcspec`):
```
 -$(DEPLOYMENT_TARGET_CLANG_FLAG_NAME)=$($(DEPLOYMENT_TARGET_SETTING_NAME))
```
