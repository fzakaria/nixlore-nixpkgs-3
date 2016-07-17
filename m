From: "Kranium Gikos Mendoza" <kranium@gikos.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] fritzing: fix qmake4Hook build pass phoenix.pro and return unpack logic which were removed in 0b88755
Date: Sun, 17 Jul 2016 15:00:04 +0000
Message-ID: <17043.patch.dd778f175671@nixpkgs.nixlore.dev>
In-Reply-To: <17043@nixpkgs.nixlore.dev>
References: <17043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17043/commits/dd778f175671d295d98231109917cb12e8de3594
X-GitHub-Login: womfoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/electronics/fritzing/default.nix           | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/applications/science/electronics/fritzing/default.nix b/pkgs/applications/science/electronics/fritzing/default.nix
index 110759ea292c..3f80ed2866d3 100644
--- a/pkgs/applications/science/electronics/fritzing/default.nix
+++ b/pkgs/applications/science/electronics/fritzing/default.nix
@@ -9,8 +9,18 @@ stdenv.mkDerivation rec {
     sha256 = "181qnknq1j5x075icpw2qk0sc4wcj9f2hym533vs936is0wxp2gk";
   };
 
+  unpackPhase = ''
+    tar xjf ${src}
+  '';
+
   buildInputs = [ qtbase qtsvg boost qmakeHook ];
 
+  qmakeFlags = [ "phoenix.pro" ];
+
+  preConfigure = ''
+    cd fritzing-${version}.source
+  '';
+  
   meta = {
     description = "An open source prototyping tool for Arduino-based projects";
     homepage = http://fritzing.org/;
