From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/25] freeorion: fix boost / boost::python
Date: Fri, 11 Dec 2026 15:23:42 +0000
Message-ID: <600851.patch.b76003fc5f25@nixpkgs.nixlore.dev>
In-Reply-To: <600851@nixpkgs.nixlore.dev>
References: <600851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600851/commits/b76003fc5f25c37ca0eb9c532ed28d3307096f55
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211152342.WiVkbhkNX4U59ewGeV6MAGzMCCk1X8PFvGqTbjjKlbw@z>

---
 pkgs/by-name/fr/freeorion/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fr/freeorion/package.nix b/pkgs/by-name/fr/freeorion/package.nix
index 8e022a6aaf60..33f0f23c43b8 100644
--- a/pkgs/by-name/fr/freeorion/package.nix
+++ b/pkgs/by-name/fr/freeorion/package.nix
@@ -35,10 +35,8 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   buildInputs = [
-    (boost.override {
-      enablePython = true;
-      python = python3;
-    })
+    boost
+    python3.pkgs.boost
     (python3.withPackages (p: with p; [ pycodestyle ]))
     SDL2
     freetype
