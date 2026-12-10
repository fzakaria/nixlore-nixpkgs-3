From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mobapp-game: init at 0.9.8
Date: Thu, 10 Dec 2026 22:38:30 +0000
Message-ID: <600533.patch.9a4ddc0300f2@nixpkgs.nixlore.dev>
In-Reply-To: <600533@nixpkgs.nixlore.dev>
References: <600533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600533/commits/9a4ddc0300f2dd2e2e08acec64062ec4da7e0f4c
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210223830.kIl92EMg3IS2sEaTVcf6pELAvLUTFPoXwZZT0pu-8h4@z>

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 pkgs/by-name/mo/mobapp-game/deps.json   | 95 +++++++++++++++++++++++++
 pkgs/by-name/mo/mobapp-game/package.nix | 91 +++++++++++++++++++++++
 2 files changed, 186 insertions(+)
 create mode 100644 pkgs/by-name/mo/mobapp-game/deps.json
 create mode 100644 pkgs/by-name/mo/mobapp-game/package.nix

diff --git a/pkgs/by-name/mo/mobapp-game/deps.json b/pkgs/by-name/mo/mobapp-game/deps.json
new file mode 100644
index 000000000000..ee329de41c76
--- /dev/null
+++ b/pkgs/by-name/mo/mobapp-game/deps.json
@@ -0,0 +1,95 @@
+{
+ "!comment": "This is a nixpkgs Gradle dependency lockfile. For more details, refer to the Gradle section in the nixpkgs manual.",
+ "!version": 1,
+ "https://plugins.gradle.org/m2": {
+  "com/googlecode/javaewah#JavaEWAH/1.2.3": {
+   "jar": "sha256-1lImlJcTxMYaeE9BxRFn57Axb5N2Q5jrup5DNrPZVMI=",
+   "pom": "sha256-5O1sZpYgNm+ZOSBln+CsfLyD11PbwNwOseUplzr5byM="
+  },
+  "commons-codec#commons-codec/1.17.0": {
+   "jar": "sha256-9wDegKwnDQNE/ep0aCAdi5yAXlxkgzHDYZ8u4GfM/Fk=",
+   "pom": "sha256-wBxM2l5Aj0HtHYPkoKFwz1OAG2M4q6SfD5BHhrwSFPw="
+  },
+  "org/ajoberstar/grgit#grgit-core/5.3.3": {
+   "jar": "sha256-AgWlFQMh7MvK6A+jF+wcvgOMhoiQVzNtcvbiIXO28E0=",
+   "module": "sha256-5hoJH9kfO2rQJbKmDAdJIMnqhjZpBE3aAK11+Rq7Vlk=",
+   "pom": "sha256-wH7YF+3gLMIROQ1n56J0TJ0BRAnvDnE8f+zHqmo7Os4="
+  },
+  "org/ajoberstar/grgit#grgit-gradle/5.3.3": {
+   "jar": "sha256-hInXWlql2X4/82x4Y+d3COuPrjiSujAaYvUjZ81z8ZI=",
+   "module": "sha256-uWBB4Zq8u0HEDlydqFkt1V5+63QLV2/t/Kl41a4rQgQ=",
+   "pom": "sha256-YbgqXcmmNTVuHUMHqCfK3M7PCy8CdS4fYqVeErVePfw="
+  },
+  "org/ajoberstar/grgit#org.ajoberstar.grgit.gradle.plugin/5.3.3": {
+   "pom": "sha256-e7rya2qLK2RM6Tmu+RT7JnRRwtCUET72RUdpG4+7bOk="
+  },
+  "org/apache#apache/31": {
+   "pom": "sha256-VV0MnqppwEKv+SSSe5OB6PgXQTbTVe6tRFIkRS5ikcw="
+  },
+  "org/apache/commons#commons-parent/69": {
+   "pom": "sha256-1Q2pw5vcqCPWGNG0oDtz8ZZJf8uGFv0NpyfIYjWSqbs="
+  },
+  "org/eclipse/jgit#org.eclipse.jgit-parent/6.10.1.202505221210-r": {
+   "pom": "sha256-qosjJzQVcamIZ/iB7cYgVHtAmOlR87a72c9wxH4pUMw="
+  },
+  "org/eclipse/jgit#org.eclipse.jgit/6.10.1.202505221210-r": {
+   "jar": "sha256-jwE1ykXQDE2o57oultROGt5FK/J515yk61SSHo8nlSw=",
+   "pom": "sha256-zVAKQncnlazpys4jPeQGGUMRdJR+MNLCRUVGJgA1ztw="
+  },
+  "org/junit#junit-bom/5.10.2": {
+   "module": "sha256-3iOxFLPkEZqP5usXvtWjhSgWaYus5nBxV51tkn67CAo=",
+   "pom": "sha256-Fp3ZBKSw9lIM/+ZYzGIpK/6fPBSpifqSEgckzeQ6mWg="
+  },
+  "org/slf4j#slf4j-api/1.7.36": {
+   "jar": "sha256-0+9XXj5JeWeNwBvx3M5RAhSTtNEft/G+itmCh3wWocA=",
+   "pom": "sha256-+wRqnCKUN5KLsRwtJ8i113PriiXmDL0lPZhSEN7cJoQ="
+  },
+  "org/slf4j#slf4j-parent/1.7.36": {
+   "pom": "sha256-uziNN/vN083mTDzt4hg4aTIY3EUfBAQMXfNgp47X6BI="
+  },
+  "org/sonatype/oss#oss-parent/5": {
+   "pom": "sha256-FnjUEgpYXYpjATGu7ExSTZKDmFg7fqthbufVqH9SDT0="
+  }
+ },
+ "https://repo.maven.apache.org/maven2": {
+  "com/github/oshi#oshi-common/6.12.0": {
+   "jar": "sha256-V3ZvWsLZaUHQVCtWiWQL/OQQjNfjdB0p6glsXGKZGSQ=",
+   "pom": "sha256-uytVjnVP+VZYoLJS0wAbzJjPjsFdlOYxrpq0AiAKvNk="
+  },
+  "com/github/oshi#oshi-core/6.12.0": {
+   "jar": "sha256-uqTj5aTRoinY+hWXe9iqZH/vgbrMsjZpdzKWNb14Aig=",
+   "pom": "sha256-v4CQyV0sFp2/33adzs16YSOXzMV/x725bKjyMomhllM="
+  },
+  "com/github/oshi#oshi-parent/6.12.0": {
+   "pom": "sha256-UPpJp2ToCOVSzJ2DahKJyXpkKNVGyX1t7OzOJnGEg5M="
+  },
+  "net/java/dev/jna#jna-platform/5.18.1": {
+   "jar": "sha256-rRTBsexPQ9OWIxIZ36Y16/go9zjqyfiQ6hvAd5WJLZo=",
+   "pom": "sha256-OdU4qVmaRHR3CDiGXtQs+j5rPRMIbLHld7i7QxSNGmU="
+  },
+  "net/java/dev/jna#jna/5.14.0": {
+   "pom": "sha256-4E4llRUB3yWtx7Hc22xTNzyUiXuE0+FJISknY+4Hrj0="
+  },
+  "net/java/dev/jna#jna/5.18.1": {
+   "jar": "sha256-JgxLHiKx254RDuRBxPE84RX4QfpIxB14dQmGIUs5VVc=",
+   "pom": "sha256-mLYq5v8oDXR/s1n8QuSP7RE9Rbw3Kagj3DC4MIqAZkU="
+  },
+  "net/sf/jopt-simple#jopt-simple/6.0-alpha-3": {
+   "jar": "sha256-1EDOuDnWrbXPqBqjIYE9YCVeaKPpylZMkRJlmTEKveU=",
+   "pom": "sha256-wTAtZV+AMPqkzRYATFLGX39cr2XbAZU9/CXSQ9thq+Q="
+  },
+  "org/slf4j#slf4j-api/2.0.17": {
+   "jar": "sha256-e3UdlSBhlU1av+1xgcH2RdM2CRtnmJFZHWMynGIuuDI=",
+   "pom": "sha256-FQxAKH987NwhuTgMqsmOkoxPM8Aj22s0jfHFrJdwJr8="
+  },
+  "org/slf4j#slf4j-bom/2.0.17": {
+   "pom": "sha256-940ntkK0uIbrg5/BArXNn+fzDzdZn/5oGFvk4WCQMek="
+  },
+  "org/slf4j#slf4j-parent/2.0.17": {
+   "pom": "sha256-lc1x6FLf2ykSbli3uTnVfsKy5gJDkYUuC1Rd7ggrvzs="
+  },
+  "org/sonatype/oss#oss-parent/7": {
+   "pom": "sha256-tR+IZ8kranIkmVV/w6H96ne9+e9XRyL+kM5DailVlFQ="
+  }
+ }
+}
diff --git a/pkgs/by-name/mo/mobapp-game/package.nix b/pkgs/by-name/mo/mobapp-game/package.nix
new file mode 100644
index 000000000000..4707f3f2ccc4
--- /dev/null
+++ b/pkgs/by-name/mo/mobapp-game/package.nix
@@ -0,0 +1,91 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  makeWrapper,
+  gradle,
+  jre_minimal,
+  sdl3,
+}:
+let
+  jre = jre_minimal.override {
+    modules = [
+      "java.desktop"
+      "java.logging"
+    ];
+  };
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "mobapp-game";
+  version = "0.9.8";
+
+  src = fetchFromGitHub {
+    owner = "vipaoL";
+    repo = "mobapp-game";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-56NTPxyga9Vi6JhlZjBMkkxZEJU+6Pd1riymqXxril4=";
+    fetchSubmodules = true;
+  };
+
+  mitmCache = gradle.fetchDeps {
+    inherit (finalAttrs) pname;
+    data = ./deps.json;
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    gradle
+    makeWrapper
+  ];
+
+  runtimeDeps = [
+    sdl3
+  ];
+
+  postPatch = ''
+    substituteInPlace desktop/build.gradle --replace-fail \
+      'getVersionName()' "'v${finalAttrs.version}'"
+  '';
+
+  preConfigure = ''
+    cd desktop
+  '';
+
+  gradleBuildTask = "jar";
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 build/libs/mobapp-game-desktop-*.jar \
+      "$out"/share/mobapp-game/mobapp-game-desktop.jar
+    install -Dm644 packaging/freedesktop/io.github.vipaol.mobapp-game.desktop \
+      "$out"/share/applications/io.github.vipaol.mobapp-game.desktop
+    install -Dm644 packaging/freedesktop/io.github.vipaol.mobapp-game.metainfo.xml \
+      "$out"/share/metainfo/io.github.vipaol.mobapp-game.metainfo.xml
+    install -Dm644 packaging/freedesktop/io.github.vipaol.mobapp-game.mime.xml \
+      "$out"/share/mime/packages/io.github.vipaol.mobapp-game.xml
+    install -Dm644 packaging/freedesktop/io.github.vipaol.mobapp-game.png \
+      "$out"/share/icons/hicolor/256x256/apps/io.github.vipaol.mobapp-game.png
+
+    mkdir -p "$out"/bin
+    makeWrapper "${lib.getExe jre}" "$out"/bin/mobapp-game \
+      --add-flags "-jar $out/share/mobapp-game/mobapp-game-desktop.jar" \
+      --add-flags "--workdir \"\''${XDG_DATA_HOME:-\$HOME/.local/share}/mobapp-game\"" \
+      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath finalAttrs.runtimeDeps}
+
+    runHook postInstall
+  '';
+
+  __darwinAllowLocalNetworking = true;
+  __structuredAttrs = true;
+
+  meta = {
+    description = "A crossplatform game based on emini physics engine";
+    homepage = "https://github.com/vipaoL/mobapp-game";
+    changelog = "https://github.com/vipaoL/mobapp-game/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ ungeskriptet ];
+    mainProgram = "mobapp-game";
+  };
+})
