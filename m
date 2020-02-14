From: "Ian-Woo Kim" <ianwookim@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] weaken hardeningDisable from all to format.
Date: Fri, 14 Feb 2020 22:45:16 +0000
Message-ID: <80143.patch.0f9aca8033d1@nixpkgs.nixlore.dev>
In-Reply-To: <80143@nixpkgs.nixlore.dev>
References: <80143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80143/commits/0f9aca8033d1d83079b905ffb027034d3f647cd6
X-GitHub-Login: wavewave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/ogdf/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/ogdf/default.nix b/pkgs/development/libraries/ogdf/default.nix
index 438a9f3ef5ca..20b6a43158cc 100644
--- a/pkgs/development/libraries/ogdf/default.nix
+++ b/pkgs/development/libraries/ogdf/default.nix
@@ -10,7 +10,13 @@ stdenv.mkDerivation rec {
     sha256 = "0drrs8zh1097i5c60z9g658vs9k1iinkav8crlwk722ihfm1vxqd";
   };
 
-  hardeningDisable = [ "all" ];
+  # Without disabling hardening for format, the build fails with
+  # the following error.
+  #> /build/source/src/coin/CoinUtils/CoinMessageHandler.cpp:766:35: error: format not a string literal and no format arguments [-Werror=format-security]
+  #> 766 |      sprintf(messageOut_,format_+2);
+
+  hardeningDisable = [ "format" ];
+
   nativeBuildInputs = [ cmake doxygen ];
   cmakeFlags = [ "-DCMAKE_CXX_FLAGS=-fPIC" ];
 
