From: "o1lo01ol1o" <tim.pierson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] move pkg-config to nativeBuildInputs
Date: Fri, 14 Jun 2019 17:46:04 +0000
Message-ID: <63134.patch.541ec0c8c240@nixpkgs.nixlore.dev>
In-Reply-To: <63134@nixpkgs.nixlore.dev>
References: <63134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63134/commits/541ec0c8c24074037e90a57106636421f4c741da
X-GitHub-Login: o1lo01ol1o
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/proj/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/proj/default.nix b/pkgs/development/libraries/proj/default.nix
index d01a8c101ba8..9fcb847ab41a 100644
--- a/pkgs/development/libraries/proj/default.nix
+++ b/pkgs/development/libraries/proj/default.nix
@@ -10,7 +10,10 @@ stdenv.mkDerivation {
 
   doCheck = stdenv.is64bit;
 
-  buildInputs = [ sqlite pkg-config ];
+  buildInputs = [ sqlite ];
+
+  nativeBuildInputs = [ pkg-config ];
+
   meta = with stdenv.lib; {
     description = "Cartographic Projections Library";
     homepage = https://proj4.org;
