From: "Tobias Mayer" <tobim@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] zeek: set dist dir to store path
Date: Fri, 27 Dec 2019 22:01:01 +0000
Message-ID: <76589.patch.eb3ab58e3afa@nixpkgs.nixlore.dev>
In-Reply-To: <76589@nixpkgs.nixlore.dev>
References: <76589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76589/commits/eb3ab58e3afa05c2163397d8fe217ebdda062902
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/ids/zeek/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/networking/ids/zeek/default.nix b/pkgs/applications/networking/ids/zeek/default.nix
index 947abc39c21a..e8befb8d3ad8 100644
--- a/pkgs/applications/networking/ids/zeek/default.nix
+++ b/pkgs/applications/networking/ids/zeek/default.nix
@@ -15,6 +15,11 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
+  ZEEK_DIST = "${placeholder "out"}";
+  preConfigure = ''
+    substituteInPlace zeek-config.in --subst-var ZEEK_DIST
+  '';
+
   cmakeFlags = [
     "-DPY_MOD_INSTALL_DIR=${placeholder "out"}/${python.sitePackages}"
     "-DENABLE_PERFTOOLS=true"
