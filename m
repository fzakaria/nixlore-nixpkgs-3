From: "Timo Kaufmann" <timokau@zoho.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] python.pkgs.fitipy: init at 0.1.2
Date: Mon, 11 May 2020 20:19:38 +0000
Message-ID: <87621.patch.f4f749785405@nixpkgs.nixlore.dev>
In-Reply-To: <87621@nixpkgs.nixlore.dev>
References: <87621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87621/commits/f4f749785405f29b42c03fccfc232d953343b40c
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needed for mycroft-precise.
---
 .../python-modules/fitipy/default.nix         | 22 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/development/python-modules/fitipy/default.nix

diff --git a/pkgs/development/python-modules/fitipy/default.nix b/pkgs/development/python-modules/fitipy/default.nix
new file mode 100644
index 000000000000..0442504fc638
--- /dev/null
+++ b/pkgs/development/python-modules/fitipy/default.nix
@@ -0,0 +1,22 @@
+{ lib
+, fetchPypi
+, buildPythonPackage
+}:
+
+buildPythonPackage rec {
+  pname = "fitipy";
+  # do not update to 1.0.0, https://github.com/MycroftAI/mycroft-precise/pull/99/commits/c668c4e53cce2e1b43464043e69ed99d3a7269fb
+  version = "0.1.2";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0ygra7xrjdicyiljzrcxqnzxskfh9lnm9r4ka3sqb9hpphsmqd92";
+  };
+
+  meta = with lib; {
+    description = "A simple Python filesystem interface";
+    homepage = "https://github.com/MatthewScholefield/fitipy";
+    maintainers = with maintainers; [ timokau ];
+    license = licenses.mit;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e54a4e9fe456..5678348ffec2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -730,6 +730,8 @@ in {
 
   firetv = callPackage ../development/python-modules/firetv { };
 
+  fitipy = callPackage ../development/python-modules/fitipy { };
+
   flower = callPackage ../development/python-modules/flower { };
 
   flufl_bounce = callPackage ../development/python-modules/flufl/bounce.nix { };
