From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] cryptominisat: disable fortify hardening, avoid conflict w/build system
Date: Mon, 16 Jul 2018 01:39:24 +0000
Message-ID: <43594.patch.c9a546d76b7d@nixpkgs.nixlore.dev>
In-Reply-To: <43594@nixpkgs.nixlore.dev>
References: <43594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43594/commits/c9a546d76b7d4c4d79130ab9a54958d863f1c12b
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/logic/cryptominisat/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/science/logic/cryptominisat/default.nix b/pkgs/applications/science/logic/cryptominisat/default.nix
index 9bdd43bb0d01..9d80240d86f6 100644
--- a/pkgs/applications/science/logic/cryptominisat/default.nix
+++ b/pkgs/applications/science/logic/cryptominisat/default.nix
@@ -17,6 +17,8 @@ stdenv.mkDerivation rec {
 
   cmakeFlags = [ "-DENABLE_TESTING=ON" ];
 
+  hardeningDisable = [ "fortify" ];
+
   doCheck = true;
 
   checkPhase = ''
