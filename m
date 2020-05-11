From: "Timo Kaufmann" <timokau@zoho.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] python.pkgs.prettyparse: init at 1.1.0
Date: Mon, 11 May 2020 20:19:39 +0000
Message-ID: <87621.patch.29c2f72243a2@nixpkgs.nixlore.dev>
In-Reply-To: <87621@nixpkgs.nixlore.dev>
References: <87621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87621/commits/29c2f72243a29cbf686b92fb0ea8a17894969d2e
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needed for mycroft-precise.
---
 .../python-modules/prettyparse/default.nix    | 23 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/development/python-modules/prettyparse/default.nix

diff --git a/pkgs/development/python-modules/prettyparse/default.nix b/pkgs/development/python-modules/prettyparse/default.nix
new file mode 100644
index 000000000000..90a3880f252f
--- /dev/null
+++ b/pkgs/development/python-modules/prettyparse/default.nix
@@ -0,0 +1,23 @@
+{ lib
+, fetchFromGitHub
+, buildPythonPackage
+}:
+
+buildPythonPackage rec {
+  pname = "prettyparse";
+  version = "1.1.0";
+
+  src = fetchFromGitHub {
+    owner = "MatthewScholefield";
+    repo = "prettyparse";
+    rev = "v${version}";
+    sha256 = "1608494w4vp7qvisif8yf4idvn8w82bjx14crgzaj1sm31a8scr8";
+  };
+
+  meta = with lib; {
+    description = "A clean, simple way to create Python argument parsers";
+    homepage = "https://github.com/MatthewScholefield/prettyparse";
+    maintainers = with maintainers; [ timokau ];
+    license = licenses.mit;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5678348ffec2..e241200b638e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5062,6 +5062,8 @@ in {
 
   prettytable = callPackage ../development/python-modules/prettytable { };
 
+  prettyparse = callPackage ../development/python-modules/prettyparse { };
+
   property-manager = callPackage ../development/python-modules/property-manager { };
 
   prompt_toolkit = let
