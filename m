From: "Thomas Strobel" <ts468@cam.ac.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Disable tests for snapper-gui
Date: Tue, 23 Sep 2014 09:49:30 +0000
Message-ID: <4226.patch.97437ac7a1f7@nixpkgs.nixlore.dev>
In-Reply-To: <4226@nixpkgs.nixlore.dev>
References: <4226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4226/commits/97437ac7a1f7f0518b9fff57189375a4a977ef75
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 694ee88e9927..dcab11726002 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10807,6 +10807,9 @@ let
       sha256 = "7a9f86fc17dbf130526e70c3e925eac30e2c74d6b932efbf7e7cd9fbba6dc4b1";
     };
 
+    # no tests available
+    doCheck = false;
+
     propagatedBuildInputs = with pythonPackages; [ pygobject3 dbus ];
 
     meta = {
