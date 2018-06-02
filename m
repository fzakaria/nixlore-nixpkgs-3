From: "Pasquale" <p3dimaria@hotmail.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] webcamoid:added meta attribute
Date: Sat, 02 Jun 2018 23:16:15 +0000
Message-ID: <41398.patch.3d0e93beb2cd@nixpkgs.nixlore.dev>
In-Reply-To: <41398@nixpkgs.nixlore.dev>
References: <41398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41398/commits/3d0e93beb2cd01d38f9641f2c1f7cd4aea3d6c5d
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/webcamoid/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/graphics/webcamoid/default.nix b/pkgs/applications/graphics/webcamoid/default.nix
index 9ae4b71c0cd9..b49ae44cbe7f 100644
--- a/pkgs/applications/graphics/webcamoid/default.nix
+++ b/pkgs/applications/graphics/webcamoid/default.nix
@@ -18,4 +18,9 @@ stdenv.mkDerivation rec{
     libav libpulseaudio
   ];
   nativeBuildInputs = [ qmake ];
+  meta = {
+    mantainers = [];
+    description = "a full featured webcam capture application";
+    platforms = stdenv.lib.platforms.linux;
+  };
 }
