From: "kragniz" <kragniz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cool-retro-term fails to run
Date: Wed, 30 Dec 2015 17:03:17 +0000
Message-ID: <12027.c168034744@nixpkgs.nixlore.dev>
In-Reply-To: <12027@nixpkgs.nixlore.dev>
References: <12027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12027#issuecomment-168034744
X-GitHub-Login: kragniz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried removing the whole block:

``` diff
@@ -12,11 +12,6 @@ stdenv.mkDerivation rec {

   buildInputs = [ qtbase qtquick1 ];

-  patchPhase = ''
-    substituteInPlace qmltermwidget.pro \
-      --replace '$$[QT_INSTALL_QML]' "/lib/qml/"
-  '';
-
   configurePhase = "qmake PREFIX=$out";

   installPhase=''make INSTALL_ROOT="$out" install'';
```

cool-retro-term gives the same error (`qrc:/PreprocessedTerminal.qml:24 module "QMLTermWidget" is not installed`), however.
