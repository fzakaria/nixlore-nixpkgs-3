From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtwebengine: add patch for CVE-2019-13720
Date: Mon, 04 Nov 2019 21:19:29 +0000
Message-ID: <72794.rc342275030@nixpkgs.nixlore.dev>
In-Reply-To: <72794.rc342270267@nixpkgs.nixlore.dev>
References: <72794@nixpkgs.nixlore.dev> <72794.rc342270267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72794#discussion_r342275030
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/modules/qtwebengine.nix b/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
> @@ -101,6 +101,16 @@ EOF
> 
>      substituteInPlace src/3rdparty/chromium/sandbox/mac/BUILD.gn \
>        --replace 'libs = [ "sandbox" ]' 'libs = [ "/usr/lib/libsandbox.1.dylib" ]'
> +
> +    # patch for CVE-2019-13720, can be removed when it is included in the next upstream release
> +    # https://bugreports.qt.io/browse/QTBUG-1019226
> +    cd src/3rdparty
> +    patch -p1 < ${fetchpatch {

Thanks, of course that's the better solution.
