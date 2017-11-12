From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No way to install OpenJFX (JavaFX for OpenJDK) and use it for development
Date: Sun, 12 Nov 2017 18:35:56 +0000
Message-ID: <16727.c343757298@nixpkgs.nixlore.dev>
In-Reply-To: <16727@nixpkgs.nixlore.dev>
References: <16727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16727#issuecomment-343757298
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are the JAR files after the build-phase:

```
./apps/samples/Ensemble8/lib/lucene-grouping-3.2.0.jar
./apps/samples/Ensemble8/lib/lucene-core-3.2.0.jar
./tests/system/build/libs/systemTests.jar
./modules/swing/build/libs/swing.jar
./modules/base/build/libs/base.jar
./modules/media/build/libs/media.jar
./modules/builders/build/libs/builders.jar
./modules/controls/build/libs/controls.jar
./modules/graphics/build/libs/graphics.jar
./modules/fxml/build/libs/fxml.jar
./modules/extensions/build/libs/extensions.jar
./modules/web/build/libs/web.jar
./modules/fxpackager/build/libs/ant-javafx.jar
./modules/fxpackager/build/libs/packager.jar
./modules/swt/build/libs/swt.jar
./modules/jmx/build/libs/jmx.jar
./build/sdk/lib/ant-javafx.jar
./build/sdk/lib/packager.jar
./build/sdk/lib/javafx-mx.jar
./build/sdk/rt/lib/jfxswt.jar
./build/sdk/rt/lib/ext/jfxrt.jar
./build/libs/stringtemplate-3.2.jar
./build/libs/swt-debug.jar
./build/libs/ant-1.8.2.jar
./build/libs/antlr-runtime-3.1.3.jar
./build/libs/antlr-3.1.3.jar
./buildSrc/build/libs/buildSrc.jar
```

That's why I was thinking about adding these lines to the installPhase like this:

```nix
    installPhase = ''
      mkdir -p $out/share/java/openjfx

      cp -v  build/sdk/lib/*.jar        $out/share/java
      cp -v  build/sdk/rt/lib/*.jar     $out/share/java
      cp -rv build/sdk/rt/lib/ext/*.jar $out/share/openjfx

      cp -rv build/sdk $out
    '';
```

but the `javac` and `java` commands still can't find OpenJFX after installing [this package](https://github.com/mekeor/config/blob/b4d5418acb2760d95510d4dc524f04c8629171a3/nix/overlays/openjfx.nix).
