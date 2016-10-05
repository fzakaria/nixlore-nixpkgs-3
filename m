From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 095/100] pythonPackages.sleekxmpp: add patch for newer pythonPackages.dns
Date: Wed, 05 Oct 2016 15:06:12 +0000
Message-ID: <19263.patch.06d72773a80f@nixpkgs.nixlore.dev>
In-Reply-To: <19263@nixpkgs.nixlore.dev>
References: <19263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19263/commits/06d72773a80ff513ae021e6865e17ce2d2a4758d
X-GitHub-Login: oida
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index af0217baa2e2..ecaef6d1bcda 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3856,7 +3856,6 @@ in modules // {
     };
   });
 
-
   contextlib2 = buildPythonPackage rec {
     name = "contextlib2-${version}";
     version = "0.5.3";
@@ -14343,6 +14342,13 @@ in modules // {
 
     propagatedBuildInputs = with self ; [ dns pyasn1 ];
 
+    patches = [
+      (pkgs.fetchpatch {
+        url = "https://patch-diff.githubusercontent.com/raw/fritzy/SleekXMPP/pull/418.patch";
+        sha256 = "1apz901jzd2gq60pncy2510qsgrl0dd49cnkgp25nimi6blnp14f";
+      })
+    ];
+
     src = pkgs.fetchurl {
       url = "mirror://pypi/s/sleekxmpp/${name}.tar.gz";
       sha256 = "1krkhkvj8xw5a6c2xlf7h1rg9xdcm9d8x2niivwjahahpvbl6krr";
