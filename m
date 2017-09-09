From: =?utf-8?q?Guillaume_Mass=C3=A9?= <masgui@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Scala-native does not support sbt 1.X yet
Date: Sat, 09 Sep 2017 12:01:06 +0000
Message-ID: <29148.patch.f39beb6f255f@nixpkgs.nixlore.dev>
In-Reply-To: <29148@nixpkgs.nixlore.dev>
References: <29148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29148/commits/f39beb6f255fb52ad797d65f7e359bbef977218d
X-GitHub-Login: MasseGuillaume
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/scala-native/scala-native/issues/915
---
 pkgs/development/tools/build-managers/sbt/scala-native.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/tools/build-managers/sbt/scala-native.nix b/pkgs/development/tools/build-managers/sbt/scala-native.nix
index 6c8b44605a35..70038ed2d3a4 100644
--- a/pkgs/development/tools/build-managers/sbt/scala-native.nix
+++ b/pkgs/development/tools/build-managers/sbt/scala-native.nix
@@ -3,6 +3,10 @@
 sbt.overrideDerivation(old: {
   nativeBuildInputs = [ makeWrapper ];
 
+  version = "0.13.16";
+
+  sha256 = "033nvklclvbirhpsiy28d3ccmbm26zcs9vb7j8jndsc1ln09awi2";
+
   postFixup = ''
     wrapProgram $out/bin/sbt \
       --set CLANG_PATH      "${llvmPackages.clang}/bin/clang" \
