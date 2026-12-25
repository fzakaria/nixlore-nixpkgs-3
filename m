From: "HypnoticOcelot" <57046530+RealHypnoticOcelot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] universal-pokemon-randomizer-fvx: init at 1.6.3
Date: Fri, 25 Dec 2026 03:03:52 +0000
Message-ID: <607113.patch.ec7127845cc0@nixpkgs.nixlore.dev>
In-Reply-To: <607113@nixpkgs.nixlore.dev>
References: <607113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607113/commits/ec7127845cc085551f81e0b2454201082b6ab876
X-GitHub-Login: RealHypnoticOcelot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |   5 +
 .../0001-Provide-BellSoft-Liberica.patch      |  14 ++
 ...hange-file-picker-starting-directory.patch |  17 ++
 .../0003-Change-config-path.patch             |  28 ++++
 .../deps.json                                 | 152 ++++++++++++++++++
 .../package.nix                               | 137 ++++++++++++++++
 6 files changed, 353 insertions(+)
 create mode 100644 pkgs/by-name/un/universal-pokemon-randomizer-fvx/0001-Provide-BellSoft-Liberica.patch
 create mode 100644 pkgs/by-name/un/universal-pokemon-randomizer-fvx/0002-Change-file-picker-starting-directory.patch
 create mode 100644 pkgs/by-name/un/universal-pokemon-randomizer-fvx/0003-Change-config-path.patch
 create mode 100644 pkgs/by-name/un/universal-pokemon-randomizer-fvx/deps.json
 create mode 100644 pkgs/by-name/un/universal-pokemon-randomizer-fvx/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 08ab82e12bda..921408a586ad 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -12172,6 +12172,11 @@
     github = "hxtmdev";
     githubId = 7771007;
   };
+  hypnoticocelot = {
+    name = "HypnoticOcelot";
+    github = "RealHypnoticOcelot";
+    githubId = 57046530;
+  };
   hythera = {
     name = "Hythera";
     github = "Hythera";
diff --git a/pkgs/by-name/un/universal-pokemon-randomizer-fvx/0001-Provide-BellSoft-Liberica.patch b/pkgs/by-name/un/universal-pokemon-randomizer-fvx/0001-Provide-BellSoft-Liberica.patch
new file mode 100644
index 000000000000..acf7c5f60bc9
--- /dev/null
+++ b/pkgs/by-name/un/universal-pokemon-randomizer-fvx/0001-Provide-BellSoft-Liberica.patch
@@ -0,0 +1,14 @@
+diff --git a/random/build.gradle.kts b/random/build.gradle.kts
+index cc15d03f..13f2be85 100644
+--- a/random/build.gradle.kts
++++ b/random/build.gradle.kts
+@@ -103,7 +103,8 @@ PlatformConfig.entries.forEach { cfg ->
+         group = "release setup"
+         // We use BellSoft Liberica because they include jmods in their normal JDK releases.
+         // At the time of writing Adoptium Eclipse Temurin does not, which caused a bunch of Jlink confusion.
+-        src("https://download.bell-sw.com/java/$javaVersion+$jdkVersion/bellsoft-jdk$javaVersion+$jdkVersion-${cfg.apiOS}-${cfg.apiArchitecture}.$extension")
++        val archive = providers.gradleProperty("jmodsArchive").get()
++        src(file(archive).toURI().toString())
+         dest(layout.buildDirectory.file("jmods/compressed/${cfg.name}.$extension"))
+         overwrite(false)
+     }
diff --git a/pkgs/by-name/un/universal-pokemon-randomizer-fvx/0002-Change-file-picker-starting-directory.patch b/pkgs/by-name/un/universal-pokemon-randomizer-fvx/0002-Change-file-picker-starting-directory.patch
new file mode 100644
index 000000000000..0a637c47c344
--- /dev/null
+++ b/pkgs/by-name/un/universal-pokemon-randomizer-fvx/0002-Change-file-picker-starting-directory.patch
@@ -0,0 +1,17 @@
+diff --git a/random/src/main/java/com/uprfvx/random/gui/RandomizerGUI.java b/random/src/main/java/com/uprfvx/random/gui/RandomizerGUI.java
+index 5ffb08ef..e6caadb9 100644
+--- a/random/src/main/java/com/uprfvx/random/gui/RandomizerGUI.java
++++ b/random/src/main/java/com/uprfvx/random/gui/RandomizerGUI.java
+@@ -4199,10 +4199,6 @@ public class RandomizerGUI {
+         // but it was written in earlier versions so it feels safer to just keep it.
+         // Feel free to investigate if you feel like it. Maybe it's entirely redundant.
+         // --voliol 2025-04-27
+-        URL location = RandomizerGUI.class.getProtectionDomain().getCodeSource().getLocation();
+-        String file = location.getFile();
+-        String plusEncoded = file.replaceAll("\\+", "%2b");
+-        File f = new File(java.net.URLDecoder.decode(plusEncoded, StandardCharsets.UTF_8));
+-        RootPath.path = f.getParentFile() + File.separator;
++        RootPath.path = System.getProperty("user.home") + "/";
+     }
+ }
+\ No newline at end of file
diff --git a/pkgs/by-name/un/universal-pokemon-randomizer-fvx/0003-Change-config-path.patch b/pkgs/by-name/un/universal-pokemon-randomizer-fvx/0003-Change-config-path.patch
new file mode 100644
index 000000000000..508487898e07
--- /dev/null
+++ b/pkgs/by-name/un/universal-pokemon-randomizer-fvx/0003-Change-config-path.patch
@@ -0,0 +1,28 @@
+diff --git a/random/src/main/java/com/uprfvx/random/gui/RandomizerGUI.java b/random/src/main/java/com/uprfvx/random/gui/RandomizerGUI.java
+index 75368ab2..d98d7f19 100644
+--- a/random/src/main/java/com/uprfvx/random/gui/RandomizerGUI.java
++++ b/random/src/main/java/com/uprfvx/random/gui/RandomizerGUI.java
+@@ -4011,7 +4011,7 @@ public class RandomizerGUI {
+         // Things that should be true by default should be manually set here
+         unloadGameOnSuccess = true;
+         batchRandomizationSettings = new BatchRandomizationSettings();
+-        File fh = new File(RootPath.path + "config.ini");
++        File fh = new File(RootPath.path + ".config/upr-fvx/config.ini");
+         if (!fh.exists() || !fh.canRead()) {
+             return;
+         }
+@@ -4109,12 +4109,13 @@ public class RandomizerGUI {
+     }
+ 
+     private boolean attemptWriteConfig() {
+-        File fh = new File(RootPath.path + "config.ini");
++        File fh = new File(RootPath.path + ".config/upr-fvx/config.ini");
+         if (fh.exists() && !fh.canWrite()) {
+             return false;
+         }
+ 
+         try {
++            Files.createDirectories(fh.toPath().getParent());
+             PrintStream ps = new PrintStream(Files.newOutputStream(fh.toPath()), true, StandardCharsets.UTF_8);
+             ps.println("theme=" + theme);
+             ps.println("checkedcustomnamesfvx=" + haveCheckedCustomNames);
diff --git a/pkgs/by-name/un/universal-pokemon-randomizer-fvx/deps.json b/pkgs/by-name/un/universal-pokemon-randomizer-fvx/deps.json
new file mode 100644
index 000000000000..10a8d3e26f30
--- /dev/null
+++ b/pkgs/by-name/un/universal-pokemon-randomizer-fvx/deps.json
@@ -0,0 +1,152 @@
+{
+ "!comment": "This is a nixpkgs Gradle dependency lockfile. For more details, refer to the Gradle section in the nixpkgs manual.",
+ "!version": 1,
+ "https://cache-redirector.jetbrains.com/intellij-dependencies": {
+  "com/jetbrains/intellij/java#java-gui-forms-rt/271.2482": {
+   "jar": "sha256-P1Fp5lVb/HdqtIZH7iJXAWUVTgAUMs0Bu0b36Cl0SjU=",
+   "pom": "sha256-y/+1luIb6grKNnaelYHZfFCLsv0YeyonFhh0JNFi+DI="
+  },
+  "com/jetbrains/intellij/java/java-gui-forms-rt/maven-metadata": {
+   "xml": {
+    "groupId": "com.jetbrains.intellij.java",
+    "lastUpdated": "20261109134628",
+    "release": "271.2482"
+   }
+  },
+  "org/jetbrains/intellij/deps#asm-all/9.6.1": {
+   "jar": "sha256-py6E77FAanqzJuCyjEN26eHr/AjAnyPt/15ucklYjfc=",
+   "pom": "sha256-sb6PEPz9zNxGZMcpdhrEZiEpbe4NiIHoMQhRuMhCes4="
+  }
+ },
+ "https://plugins.gradle.org/m2": {
+  "de/undercouch#gradle-download-task/5.7.0": {
+   "jar": "sha256-+8mtrLZlJ6OeM43t5/tKtxwEfQf2yGuDbpXXiI+Ll4c=",
+   "module": "sha256-E2VOE42mFhYRwkOhaN4wEb1i3R8sEP7Fs8bgG6x02J0=",
+   "pom": "sha256-GueknyaugyKYiuehSxnHB6P/UlDOc6kY98qQADF79zo="
+  },
+  "de/undercouch/download#de.undercouch.download.gradle.plugin/5.7.0": {
+   "pom": "sha256-jWHIbLAezW8Txd9FLrq78rENH10MEICHlR0YR4cOCVs="
+  },
+  "io/github/file5#intellij-idea-guidesigner-plugin/1.0.2": {
+   "jar": "sha256-Sk4UKIyqJGwqjFJ19kx2R5QEP5VdIi5Yl8kejhYK9bI=",
+   "module": "sha256-XwnGnWKU6OEDtwCHa4X/HapQUcxKlnJHPqXK+hPf/8o=",
+   "pom": "sha256-Uw+rC7UnB6My0qPfR6Mebvu99WP4BoE2G49F8e6DVbE="
+  },
+  "io/github/file5/guidesigner#io.github.file5.guidesigner.gradle.plugin/1.0.2": {
+   "pom": "sha256-CwkWtZWSRDQdilKp/VG87CPaE7gyBS4IzQfgCHVi9yM="
+  }
+ },
+ "https://repo.maven.apache.org/maven2": {
+  "com/formdev#flatlaf/3.7": {
+   "jar": "sha256-HcTwjMDgESL1vGzr4dzyU4csH+gSYgj0PasxTX3rDaI=",
+   "module": "sha256-emoJNvIysQNuIKQ/ryVpOIPtK5oxHDqsw0xqTpQIp5A=",
+   "pom": "sha256-WjTycLdDJPBQRkA49nTtUDGhtsUePZVL2tht1Zmdq+w="
+  },
+  "com/jgoodies#forms/1.1-preview": {
+   "jar": "sha256-JrD8dF6gUbV0Yr4ioVDHYA26xnFrJMxgpezA6AhcQaA=",
+   "pom": "sha256-fUMCsVHgRZfNBfrDHhnU6s7F6OlutbJSRKBubNPGTkc="
+  },
+  "jaxen#jaxen/1.2.0": {
+   "jar": "sha256-cP7vndda0GTe8Fo86Jda66UV7n0b4UbRIZnIgopkF0w=",
+   "pom": "sha256-zEgr+qIqVQepb6WzorYVkRRDrT9zZOAgBNGQsGfzsH8="
+  },
+  "net/java/dev/jna#jna/5.18.1": {
+   "jar": "sha256-JgxLHiKx254RDuRBxPE84RX4QfpIxB14dQmGIUs5VVc=",
+   "pom": "sha256-mLYq5v8oDXR/s1n8QuSP7RE9Rbw3Kagj3DC4MIqAZkU="
+  },
+  "org/apiguardian#apiguardian-api/1.1.2": {
+   "jar": "sha256-tQlEisUG1gcxnxglN/CzXXEAdYLsdBgyofER5bW3Czg=",
+   "module": "sha256-4IAoExN1s1fR0oc06aT7QhbahLJAZByz7358fWKCI/w=",
+   "pom": "sha256-MjVQgdEJCVw9XTdNWkO09MG3XVSemD71ByPidy5TAqA="
+  },
+  "org/jetbrains#annotations/26.1.0": {
+   "jar": "sha256-68euwlLtDH0tBMA51/AOafe4ax9JPHQdZ7PvMbmGsFQ=",
+   "module": "sha256-W07rjbph51OBYVPgxz9WKyDgF+OTk5UtTeTdMbdyYLs=",
+   "pom": "sha256-+NxQzzqsS87HQKkJVfKADkElHpxANjC3W3UtO271vuI="
+  },
+  "org/junit#junit-bom/5.10.0": {
+   "module": "sha256-6z7mEnYIAQaUqJgFbnQH0RcpYAOrpfXbgB30MLmIf88=",
+   "pom": "sha256-4AbdiJT5/Ht1/DK7Ev5e2L5lZn1bRU+Z4uC4xbuNMLM="
+  },
+  "org/junit/jupiter#junit-jupiter-api/5.10.0": {
+   "jar": "sha256-EICI/X6kao5loM5/XXWuP/eGVgZ3CgeHFfWm5XCeF9g=",
+   "module": "sha256-rlZhzTgeEJo8NXWzqy3tdHnnvdfOxKqfJtQ3iXNAl5s=",
+   "pom": "sha256-Tx3RjtVlgTdJThuDUFN5V994ExxnNYrDw/IM3vKF9xw="
+  },
+  "org/junit/jupiter#junit-jupiter-engine/5.10.0": {
+   "jar": "sha256-V+pI5veVIAeRBlu8hrcLhM0FNnxcnyrI+SaOJxVMiKg=",
+   "module": "sha256-ahCFcpBdHtGcAtzQePNMHt6zFVX1RCF24BQYJwCFYmo=",
+   "pom": "sha256-tgBsZQiRofdWh1Z2xtj+m0FqwckRfntBg0KdnxU0crU="
+  },
+  "org/junit/jupiter#junit-jupiter-params/5.10.0": {
+   "jar": "sha256-8lmnMizON1QwwiNqLcsk1KSdIgRbcjrYWviOEXBDkcI=",
+   "module": "sha256-GW9/Tv35x3OnEEwzn2AlNCuHQvz6sC+IArqAJ+0o+S4=",
+   "pom": "sha256-hJpvXnjyuDFLW10KDMymYhblwH4pWFRxJX3/CvrLELE="
+  },
+  "org/junit/jupiter#junit-jupiter/5.10.0": {
+   "jar": "sha256-jkveI+4o/EQ5dWVKeyjEEKO3jWvpa3jJmrc2lew0T3w=",
+   "module": "sha256-BXDggypUZagvBKK492Hyux4w+v4oLSowmHAV/LBQdgM=",
+   "pom": "sha256-9LAPh2BzWmAc6U0sxq0r9WpK30885g7iD1LHDa5bMxM="
+  },
+  "org/junit/platform#junit-platform-commons/1.10.0": {
+   "jar": "sha256-YIPbCMoR/KHhYJnQ3P7eAZPYCzdisnY0nYDT2lNnkbI=",
+   "module": "sha256-jLYNPfgdYG6hvj4/yuVpdlOxswPi96mCKn7RJkdF/Cc=",
+   "pom": "sha256-vkEftVMxuqETp0wRkA8HVVhasg76cMJtlQ9a4hRJALA="
+  },
+  "org/junit/platform#junit-platform-engine/1.10.0": {
+   "jar": "sha256-zTOO/QLuc5Zup1TgwMceGhH0r125wgA+S2E34RkVWr4=",
+   "module": "sha256-duCMg/k91SuD6IW5AJIMHcheNoaID2ZTrysiMX9N3jc=",
+   "pom": "sha256-+RGG4YGx4VrofVJ5uaKzDGLO1ROQE6NJoQu03hL6+YI="
+  },
+  "org/junit/platform#junit-platform-launcher/1.10.0": {
+   "jar": "sha256-jGC2YawXBwGmNd/GdWXvu4yFtcXN1aSpV246AVxxEaQ=",
+   "module": "sha256-9dy3QIxCQmA/mb1c3GNcQGbRioKNuF7TcAqo3T6vGmk=",
+   "pom": "sha256-Z3Xvl0dO7JwTo1If5iAPmqG4cegyc9q1VfgEgGW7wRI="
+  },
+  "org/opentest4j#opentest4j/1.3.0": {
+   "jar": "sha256-SOLfY2yrZWPO1k3N/4q7I1VifLI27wvzdZhoLd90Lxs=",
+   "module": "sha256-SL8dbItdyU90ZSvReQD2VN63FDUCSM9ej8onuQkMjg0=",
+   "pom": "sha256-m/fP/EEPPoNywlIleN+cpW2dQ72TfjCUhwbCMqlDs1U="
+  }
+ },
+ "https://www.jetbrains.com/intellij-repository/releases/com/jetbrains/intellij": {
+  "java#java-compiler-ant-tasks/263.8311.190": {
+   "jar": "sha256-HyVLmuVO6/XIPcVG3Y8wVTB1SwDFJz2yAubD0kI+Vvc=",
+   "pom": "sha256-cLN5wkGrfaZOZTfh0INbGLEjn3tvgG0EGKoev9slGDw="
+  },
+  "java#java-compiler-instrumentation-util-java8/263.8311.190": {
+   "jar": "sha256-QhdpiC3NzA1umnnmhYCKLlmYYPM5oDuWWZNp65MTbBQ=",
+   "pom": "sha256-KeOP3JWJdVREsr1iTyd54/zEDKQZU2t+oqACw8qmjzE="
+  },
+  "java#java-compiler-instrumentation-util/263.8311.190": {
+   "jar": "sha256-/fxdvIpggBtxPBR3qhfYPXyuugy+PgQCJS232D5bQFA=",
+   "pom": "sha256-DJP1EisIiaZEeDTY9qqwexykg/zciw2CWunHPrkgPkw="
+  },
+  "java#java-gui-forms-compiler/263.8311.190": {
+   "jar": "sha256-nFKCzK64NN9mDlXJYThay0P1cKggJ31M1/R8GZMukio=",
+   "pom": "sha256-juiADfP77IIQH5xroLdFm/ihJORtmMRy+E5uBLgQd4c="
+  },
+  "java#java-gui-forms-rt/263.8311.190": {
+   "jar": "sha256-P1Fp5lVb/HdqtIZH7iJXAWUVTgAUMs0Bu0b36Cl0SjU=",
+   "pom": "sha256-WpEd2F9uCZCYGg5ih/dvTn8+YvZG15TM1okC1E+9eX4="
+  },
+  "java/java-compiler-ant-tasks/maven-metadata": {
+   "xml": {
+    "groupId": "com.jetbrains.intellij.java",
+    "lastUpdated": "20261203205936",
+    "release": "263.8311.190"
+   }
+  },
+  "java/java-gui-forms-rt/maven-metadata": {
+   "xml": {
+    "groupId": "com.jetbrains.intellij.java",
+    "lastUpdated": "20261203205937",
+    "release": "263.8311.190"
+   }
+  },
+  "platform#util-jdom/263.8311.190": {
+   "jar": "sha256-ox4hcedH6jzebESjsuQ/ZkrO0OLcgmDLW6b/3prFaNI=",
+   "pom": "sha256-kbBZAd4Y26mxzld4y3gmaIwjCSP8SKMLAitowpcP4W4="
+  }
+ }
+}
diff --git a/pkgs/by-name/un/universal-pokemon-randomizer-fvx/package.nix b/pkgs/by-name/un/universal-pokemon-randomizer-fvx/package.nix
new file mode 100644
index 000000000000..57847031ceaf
--- /dev/null
+++ b/pkgs/by-name/un/universal-pokemon-randomizer-fvx/package.nix
@@ -0,0 +1,137 @@
+{
+  stdenv,
+  lib,
+  openjdk25,
+  fetchFromGitHub,
+  fetchurl,
+  makeDesktopItem,
+  copyDesktopItems,
+  makeWrapper,
+  gradle_9,
+}:
+
+let
+  # This package uses a pre-built version of Bellsoft's Liberica JDK.
+  # The javaVersion, jdkVersion, os, architecture, and extension are used
+  # to construct the download URL for the build.
+  # buildType is used later, to run the correct Gradle build task.
+  javaVersion = "25.0.2";
+  jdkVersion = "12";
+  buildArch =
+    {
+      x86_64-linux = {
+        buildType = "Linuxx86";
+        os = "linux";
+        architecture = "amd64";
+        extension = "tar.gz";
+      };
+      aarch64-linux = {
+        buildType = "LinuxARM";
+        os = "linux";
+        architecture = "aarch64";
+        extension = "tar.gz";
+      };
+      aarch64-darwin = {
+        buildType = "MacARM";
+        os = "macos";
+        architecture = "aarch64";
+        extension = "tar.gz";
+      };
+    }
+    .${stdenv.hostPlatform.system}
+      or (throw "universal-pokemon-randomizer-fvx: unsupported system ${stdenv.hostPlatform.system} for package");
+  openjdkPrebuilt = fetchurl {
+    url = "https://download.bell-sw.com/java/${javaVersion}+${jdkVersion}/bellsoft-jdk${javaVersion}+${jdkVersion}-${buildArch.os}-${buildArch.architecture}.${buildArch.extension}";
+    hash =
+      {
+        x86_64-linux = "sha256-jcP0RRsK/+AKbU2gqiMxJAv30UKjU/9SlnNQH4vQnEo=";
+        aarch64-linux = "sha256-m8Sy63vit9Hkgb+DxshttTdbXlaSWwg9PU7yENz24Lg=";
+        aarch64-darwin = "sha256-B5WqizYxg5qKtBqUy5TqVnJ/pi4nSZGVU9iWWrPSG28=";
+        # In order to get hash, use nix-prefetch-url <url>, and then
+        # use the outputted hash in nix-hash --to-sri --type sha256 'hash'
+      }
+      .${stdenv.hostPlatform.system};
+  };
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "universal-pokemon-randomizer-fvx";
+  version = "1.6.3";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "upr-fvx";
+    repo = "universal-pokemon-randomizer-fvx";
+    tag = "vFVX${finalAttrs.version}";
+    hash = "sha256-IUM47xeJWfdnmH/wc0vSwxV9U766ymTry+SqFghlX34=";
+  };
+
+  nativeBuildInputs = [
+    makeWrapper
+    gradle_9
+    copyDesktopItems
+  ];
+
+  patches = [
+    ./0001-Provide-BellSoft-Liberica.patch
+    ./0002-Change-file-picker-starting-directory.patch
+    ./0003-Change-config-path.patch
+  ];
+
+  mitmCache = gradle_9.fetchDeps {
+    inherit (finalAttrs) pname;
+    data = ./deps.json; # To generate a new ./deps.json, run $(nix build .#universal-pokemon-randomizer-fvx.mitmCache.updateScript --print-out-paths)
+  };
+
+  # this is required for using mitm-cache on Darwin
+  __darwinAllowLocalNetworking = true;
+
+  gradleBuildTask = "random:moveIntoReleaseDir${buildArch.buildType}";
+
+  gradleFlags = [
+    "-PjmodsArchive=${openjdkPrebuilt}"
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/${finalAttrs.pname}
+    cp -R random/build/target/Linux_x86/data $out/share/${finalAttrs.pname}/data
+
+    mkdir -p $out/bin
+    makeWrapper ${lib.getExe openjdk25} $out/bin/${finalAttrs.pname} \
+      --add-flags "-Xmx4608M -jar $out/bin/UPR-FVX.jar please-use-the-launcher"
+    cp random/build/target/Linux_x86/UPR-FVX.jar $out/bin
+
+    runHook postInstall
+  '';
+
+  postPatch = ''
+    substituteInPlace random/src/main/java/com/uprfvx/random/customnames/CustomNamesSet.java \
+      --replace-fail '"data/trainer_and_mon_names"' '"${placeholder "out"}/share/${finalAttrs.pname}/data/trainer_and_mon_names"'
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "universal-pokemon-randomizer-fvx";
+      exec = "universal-pokemon-randomizer-fvx";
+      comment = "Pokémon game randomizer for generations 1-7";
+      desktopName = "Universal Pokemon Randomizer FVX";
+      icon = "${finalAttrs.src}/docs/src/assets/images/gen5_pokeball.png";
+    })
+  ];
+
+  meta = {
+    description = "Pokémon game randomizer for generations 1-7";
+    homepage = "https://github.com/upr-fvx/universal-pokemon-randomizer-fvx/releases/tag/vFVX${finalAttrs.version}";
+    license = lib.licenses.gpl3;
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+      "aarch64-darwin"
+    ];
+    mainProgram = "universal-pokemon-randomizer-fvx";
+    maintainers = with lib.maintainers; [ hypnoticocelot ];
+  };
+})
