From: "Juanjo Presa" <juanjop@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/23] pythonPackages.pysonos: init at 0.0.11
Date: Sun, 28 Apr 2019 10:49:23 +0000
Message-ID: <60366.patch.6a81ece86f62@nixpkgs.nixlore.dev>
In-Reply-To: <60366@nixpkgs.nixlore.dev>
References: <60366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60366/commits/6a81ece86f627bbf32f69899322b47bd3a1181f9
X-GitHub-Login: oneingan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pysonos/default.nix        | 28 +++++++++++++++++++
 .../home-assistant/component-packages.nix     |  4 +--
 pkgs/top-level/python-packages.nix            |  2 ++
 3 files changed, 32 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/python-modules/pysonos/default.nix

diff --git a/pkgs/development/python-modules/pysonos/default.nix b/pkgs/development/python-modules/pysonos/default.nix
new file mode 100644
index 000000000000..a729df108ad6
--- /dev/null
+++ b/pkgs/development/python-modules/pysonos/default.nix
@@ -0,0 +1,28 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, xmltodict
+, requests
+, ifaddr
+}:
+
+buildPythonPackage rec {
+  pname = "pysonos";
+  version = "0.0.11";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "145pw02fkzlff13djkl51z6m3dfn46wf0qwn035di69vm9bzvbl9";
+  };
+
+  propagatedBuildInputs = [ xmltodict requests ifaddr ];
+
+  # Need to override pytest-conv to an old version
+  doCheck = false;
+
+  meta = {
+    homepage = https://github.com/amelchio/pysonos;
+    description = "A SoCo fork with fixes for Home Assistant.";
+    license = lib.licenses.mit;
+  };
+}
diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index 48fa3793d9a2..73b94865e35d 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -1632,8 +1632,8 @@
     "sonarr.sensor" = ps: with ps; [  ];
     "songpal" = ps: with ps; [  ];
     "songpal.media_player" = ps: with ps; [  ];
-    "sonos" = ps: with ps; [  ];
-    "sonos.media_player" = ps: with ps; [  ];
+    "sonos" = ps: with ps; [ pysonos ];
+    "sonos.media_player" = ps: with ps; [ pysonos ];
     "sony_projector" = ps: with ps; [  ];
     "sony_projector.switch" = ps: with ps; [  ];
     "soundtouch" = ps: with ps; [  ];
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 85c961a40e94..029d9539ac69 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3998,6 +3998,8 @@ in {
 
   pyserial = callPackage ../development/python-modules/pyserial {};
 
+  pysonos = callPackage ../development/python-modules/pysonos { };
+
   pymongo = callPackage ../development/python-modules/pymongo {};
 
   pyperclip = callPackage ../development/python-modules/pyperclip { };
