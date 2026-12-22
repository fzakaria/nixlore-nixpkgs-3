From: "qbisicwate" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/23] parmetis: propagate metis
Date: Tue, 22 Dec 2026 14:24:28 +0000
Message-ID: <605994.patch.81e5b9651d0b@nixpkgs.nixlore.dev>
In-Reply-To: <605994@nixpkgs.nixlore.dev>
References: <605994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605994/commits/81e5b9651d0b6962f27fecf6fd5a4273a418b76a
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222142428.AXoi0MuxgTSuk9IxFZTnqAHVpaMzIMhbgB05kCfg0Hk@z>

---
 pkgs/by-name/pa/parmetis/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pa/parmetis/package.nix b/pkgs/by-name/pa/parmetis/package.nix
index da3fb9ed995e..a1fd9bfcfc0b 100644
--- a/pkgs/by-name/pa/parmetis/package.nix
+++ b/pkgs/by-name/pa/parmetis/package.nix
@@ -30,10 +30,14 @@ stdenv.mkDerivation {
   enableParallelBuilding = true;
   buildInputs = [
     gklib
-    metis
     mpi
   ];
 
+  # parmetis.h includes metis.h
+  propagatedBuildInputs = [
+    metis
+  ];
+
   configurePhase = ''
     runHook preConfigure
 
