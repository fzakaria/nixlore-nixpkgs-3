From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.osxphotos: patch for CVE-2026-151931
Date: Sat, 19 Dec 2026 00:21:52 +0000
Message-ID: <604459.patch.ace0f2664877@nixpkgs.nixlore.dev>
In-Reply-To: <604459@nixpkgs.nixlore.dev>
References: <604459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604459/commits/ace0f2664877e42dadd63b5410ebdbc2affb1f04
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/osxphotos/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/osxphotos/default.nix b/pkgs/development/python-modules/osxphotos/default.nix
index ec2a13412c4a..60ea17ba58c1 100644
--- a/pkgs/development/python-modules/osxphotos/default.nix
+++ b/pkgs/development/python-modules/osxphotos/default.nix
@@ -53,6 +53,15 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-nqNM5Y1+PTFybs2aouLW8UnI9BWbbZU0kD2Whfel7ng=";
   };
 
+  patches = [
+    # https://github.com/RhetTbull/osxphotos/issues/2339
+    (fetchpatch2 {
+      name = "CVE-2026-151931.patch";
+      url = "https://github.com/RhetTbull/osxphotos/commit/a26af51168f7fb4c9eba50aeff7673182556536f.patch?full_index=1";
+      hash = "sha256-dW14Xd1ASzxsO7r+W3nwMEfRRbKW4Y0dfTA1zK+GobA=";
+    })
+  ];
+
   pythonRelaxDeps = [
     "bitmath"
     "mako"
