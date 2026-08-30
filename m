From: "Tomodachi94" <tomodachi94@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/20] crossfire-jxclient: use gradle_8
Date: Sun, 30 Aug 2026 20:45:20 +0000
Message-ID: <558158.patch.66c6ee87d6e0@nixpkgs.nixlore.dev>
In-Reply-To: <558158@nixpkgs.nixlore.dev>
References: <558158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558158/commits/66c6ee87d6e08f7cc86de839960f4be43a76f7bd
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From [Hydra](https://hydra.nixos.org/build/342812502/step/1/log):

> Task :src:model:compileJava
/build/jxclient-01471f0/src/model/src/main/java/com/realtime/crossfire/jxclient/metaserver/DefaultMetaserver.java:76: warning: [deprecation] URL(String) in URL has been deprecated
            final URL url = new URL(metaserverUrl);
                            ^
1 warning

> Task :src:network:compileJava

> Task :src:gui:compileJava
/build/jxclient-01471f0/src/gui/src/main/java/com/realtime/crossfire/jxclient/main/JXClient.java:297: warning: [deprecation] init(@org.jetbrains.annotations.NotNull GuiManager) in GuiManagerCommandCallback has been deprecated
                                        commandCallback.init(guiManager);
                                                       ^
/build/jxclient-01471f0/src/gui/src/main/java/com/realtime/crossfire/jxclient/scripts/DefaultScriptProcess.java:86: warning: [deprecation] exec(String) in Runtime has been deprecated
        process = Runtime.getRuntime().exec(filename);
---
 pkgs/by-name/cr/crossfire-jxclient/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cr/crossfire-jxclient/package.nix b/pkgs/by-name/cr/crossfire-jxclient/package.nix
index c33183d6e8c9..6451395d1947 100644
--- a/pkgs/by-name/cr/crossfire-jxclient/package.nix
+++ b/pkgs/by-name/cr/crossfire-jxclient/package.nix
@@ -3,11 +3,14 @@
   lib,
   fetchgit,
   makeWrapper,
-  gradle,
+  gradle_8,
   jre,
   ffmpeg,
 }:
-
+let
+  # A couple of deprecated features get used here; see git log for details
+  gradle = gradle_8;
+in
 stdenv.mkDerivation rec {
   pname = "crossfire-jxclient";
   version = "2025-01";
