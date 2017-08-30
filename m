From: "Piotr Bogdan" <ppbogdan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vidalia: fix build with gcc6
Date: Wed, 30 Aug 2017 16:46:10 +0000
Message-ID: <28753.patch.dd8b4e160fe8@nixpkgs.nixlore.dev>
In-Reply-To: <28753@nixpkgs.nixlore.dev>
References: <28753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28753/commits/dd8b4e160fe8d0c23dbc5ddb65f49c3c811866d6
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/vidalia/default.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/security/vidalia/default.nix b/pkgs/tools/security/vidalia/default.nix
index fc1d98806f08..7d53b3be61ad 100644
--- a/pkgs/tools/security/vidalia/default.nix
+++ b/pkgs/tools/security/vidalia/default.nix
@@ -11,7 +11,14 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ cmake qt4 doxygen ];
 
-  patches = [ ./gcc-4.7.patch ];
+  patches = [ 
+    ./gcc-4.7.patch
+    (fetchurl {
+        name = "TorSettings.h.patch";
+        url = "https://aur.archlinux.org/cgit/aur.git/plain/TorSettings.h.patch?h=vidalia";
+        sha256 = "1yvgpq60mqschfawmc3l7l86w95mxc4nplj8rf7hh9z7xl9xcqii";
+    })
+  ];
 
   meta = with stdenv.lib; {
     homepage = https://www.torproject.org/projects/vidalia.html.en;
