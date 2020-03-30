From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] tensorflow-estimator-1.x: Put back comment
Date: Mon, 30 Mar 2020 17:47:57 +0000
Message-ID: <83796.patch.cef0110b8452@nixpkgs.nixlore.dev>
In-Reply-To: <83796@nixpkgs.nixlore.dev>
References: <83796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83796/commits/cef0110b8452e236c1762f5a9e348f29ad48ff84
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tensorflow-estimator/1/default.nix          | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/tensorflow-estimator/1/default.nix b/pkgs/development/python-modules/tensorflow-estimator/1/default.nix
index 39c667357c8f..3e3d50bc6f42 100644
--- a/pkgs/development/python-modules/tensorflow-estimator/1/default.nix
+++ b/pkgs/development/python-modules/tensorflow-estimator/1/default.nix
@@ -6,6 +6,9 @@
 
 buildPythonPackage rec {
   pname = "tensorflow-estimator";
+  # This is effectively 1.15.0. Upstream tagged 1.15.0 by mistake before
+  # actually updating the version in setup.py, which is why this tag is called
+  # 1.15.1.
   version = "1.15.1";
   format = "wheel";
 
