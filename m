From: "Michael Fellinger" <m.fellinger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] gecode: meta information
Date: Wed, 10 Sep 2014 12:15:23 +0000
Message-ID: <4026.patch.6f2ffe219819@nixpkgs.nixlore.dev>
In-Reply-To: <4026@nixpkgs.nixlore.dev>
References: <4026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4026/commits/6f2ffe219819fa5bfe8ca94633b2a81fa71ddad1
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gecode/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/libraries/gecode/default.nix b/pkgs/development/libraries/gecode/default.nix
index 64496a2ab11e..a76c8ed25496 100644
--- a/pkgs/development/libraries/gecode/default.nix
+++ b/pkgs/development/libraries/gecode/default.nix
@@ -10,4 +10,12 @@ stdenv.mkDerivation rec {
   };
 
   buildInputs = [ perl ];
+
+  meta = {
+    license = stdenv.lib.licenses.mit;
+    homepage = http://www.gecode.org;
+    description = "Toolkit for developing constraint-based systems";
+    platforms = stdenv.lib.platforms.all;
+    maintainers = [ maintainers.manveru ];
+  };
 }
