From: "lukeadams" <lukeadams@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt4 build fails during installPhase [Darwin]
Date: Sun, 08 Oct 2017 14:58:30 +0000
Message-ID: <28385.c335012171@nixpkgs.nixlore.dev>
In-Reply-To: <28385@nixpkgs.nixlore.dev>
References: <28385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28385#issuecomment-335012171
X-GitHub-Login: lukeadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
  installPhase = optionalString stdenv.isDarwin ''
    cp -r lib $out

    mkdir -p $out/Applications
    mv bin/*.app $out/Applications
    rm -rf bin/*.app

    cp -r bin $out
    #cp -r include $out

    mkdir -p $out/share/doc/${name}
    mkdir -p $out/lib
    mkdir -p $out/lib/qt4/plugins
    mkdir -p $out/lib/qt4/imports
    mkdir -p $out/bin
    mkdir -p $out/include
    mkdir -p $out/share/${name}

    cp -r mkspecs $out/share/${name}
    cp -r translations $out/share/${name}
    cp -r tools/linguist/phrasebooks $out/share/${name}
    cp tools/porting/src/q3porting.xml $out/share/${name}

    cp -r plugins $out/lib/qt4
    cp -r imports $out/lib/qt4
    cp -r doc/* $out/share/doc/${name}
  '';

  postInstall = optionalString (!stdenv.isDarwin) ''
      rm -rf $out/tests
  '';
```
Gives working output. I'm testing with a few qt-dependant packages and will submit a pr later today.
